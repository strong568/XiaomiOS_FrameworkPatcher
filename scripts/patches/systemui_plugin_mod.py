#!/usr/bin/env python3
"""Universal MiuiSystemUIPlugin.apk Patcher for MIUI / HyperOS (A13-A17+).

Provides two selectable modes:
  - header_bar:
      Adds the HyperOS Control Center header bar (Clock + Weather + 3 quick buttons:
      Restart SystemUI ↻, Power Menu ⏻, Settings ⚙) via res/layout/device_controls_entry.xml,
      res/drawable/ic_cc_settings.xml, assets/weather/*.png, and crash-hardened widgets
      (htos.widget.PowerMenu, htos.widget.NAImageViewOnClickAppClass, WeatherIcons, WeatherView).
      Tapping ⏻ calls IWindowManager.showGlobalActions(), which integrates seamlessly with
      the 3-Pill Extended Power Menu in MiuiSystemUI.apk (or stock Power Menu).

  - full_mod:
      Includes everything in `header_bar` PLUS ports the full native 3-Pill Xiaomi
      MiuiGlobalActionsDialog / SliderView Extended Power Menu (Fastboot / Recovery,
      Power off / Reboot, Airplane / Silent) into MiuiSystemUIPlugin.apk:
        * Dynamically allocates non-colliding public.xml resource IDs and syncs R$*.smali
        * Adds 4 colors, 10 vector drawables, 6 localized strings (EN/VI/ZH), and updates
          slider_margin_end to 40.0dip
        * Hardens Util.forceReboot() to call IStatusBarService.reboot(I)V first (works on
          100% stock ROMs without REBOOT permission) with IPowerManager.reboot() fallback
        * Defaults Util.isExtendedPowerMenu() to enabled (1) via Settings.System without
          requiring SettingsHelper (still toggleable via `settings put system extended_power_menu 0/1`)
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

from smali_utils import find_smali_file

DEFAULT_TEMPLATE_DIR = (
    Path(__file__).resolve().parent.parent.parent / "templates" / "systemui-plugin-mod"
)

FULL_MOD_COLORS: dict[str, str] = {
    "airplane_color": "#ff1ed5b0",
    "bootloader_color": "#ffff9f1a",
    "recovery_color": "#ff17c0eb",
    "silent_color": "#ff866cff",
}

FULL_MOD_DRAWABLES: tuple[str, ...] = (
    "ic_airplane_off",
    "ic_airplane_on",
    "ic_bootloader",
    "ic_mask_airplane",
    "ic_mask_bootloader",
    "ic_mask_recovery",
    "ic_mask_silent",
    "ic_recovery",
    "ic_silent_off",
    "ic_silent_on",
)

FULL_MOD_STRINGS_EN: dict[str, str] = {
    "airplane": "Airplane",
    "bootloader": "Fastboot",
    "recovery": "Recovery",
    "silent": "Silent",
    "slider_view_content_left_description": "Slide up to reboot to Fastboot mode or slide down to reboot to Recovery mode",
    "slider_view_content_right_description": "Slide up to toggle Airplane mode or slide down to toggle Silent mode",
}

FULL_MOD_STRINGS_VI: dict[str, str] = {
    "airplane": "Máy bay",
    "bootloader": "Fastboot",
    "recovery": "Recovery",
    "silent": "Im lặng",
    "slider_view_content_left_description": "Trượt lên để vào chế độ Fastboot hoặc trượt xuống để vào chế độ Recovery",
    "slider_view_content_right_description": "Trượt lên để bật/tắt chế độ Máy bay hoặc trượt xuống để bật/tắt chế độ Im lặng",
}

FULL_MOD_STRINGS_ZH: dict[str, str] = {
    "airplane": "飞行模式",
    "bootloader": "Fastboot",
    "recovery": "Recovery",
    "silent": "静音",
    "slider_view_content_left_description": "向上滑动进入 Fastboot 模式，向下滑动进入 Recovery 模式",
    "slider_view_content_right_description": "向上滑动切换飞行模式，向下滑动切换静音模式",
}


def _ensure_xml_entries(
    xml_path: Path,
    tag: str,
    entries: dict[str, str],
    overwrite_existing: bool = False,
) -> int:
    """Insert or update `<tag name="...">value</tag>` entries in an Android values XML file."""
    if not xml_path.is_file():
        xml_path.parent.mkdir(parents=True, exist_ok=True)
        xml_path.write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n', encoding="utf-8")

    text = xml_path.read_text(encoding="utf-8", errors="ignore")
    edits = 0
    to_append: list[str] = []

    for name, value in entries.items():
        pat = re.compile(
            rf'(<{tag}\b[^>]*\bname="{re.escape(name)}"[^>]*>)(.*?)(</{tag}>)',
            re.DOTALL,
        )
        m = pat.search(text)
        if m:
            if overwrite_existing and m.group(2) != value:
                text = text[: m.start(2)] + value + text[m.end(2) :]
                edits += 1
        else:
            to_append.append(f'    <{tag} name="{name}">{value}</{tag}>')
            edits += 1

    if to_append:
        close_idx = text.rfind("</resources>")
        if close_idx == -1:
            raise RuntimeError(f"Malformed Android XML (missing </resources>): {xml_path}")
        insertion = "\n".join(to_append) + "\n"
        text = text[:close_idx] + insertion + text[close_idx:]

    if edits:
        xml_path.write_text(text, encoding="utf-8")
    return edits


def _allocate_public_ids(public_xml: Path, items: list[tuple[str, str]]) -> dict[tuple[str, str], str]:
    """Ensure every (type, name) has an entry in res/values/public.xml and return hex ID map."""
    if not public_xml.is_file():
        raise FileNotFoundError(f"public.xml not found: {public_xml}")

    text = public_xml.read_text(encoding="utf-8", errors="ignore")
    existing: dict[tuple[str, str], str] = {}
    max_by_type: dict[str, int] = {}

    pub_pat = re.compile(
        r'<public\s+type="([^"]+)"\s+name="([^"]+)"\s+id="(0x[0-9a-fA-F]+)"\s*/>'
    )
    for m in pub_pat.finditer(text):
        rtype, rname, rid = m.group(1), m.group(2), m.group(3).lower()
        existing[(rtype, rname)] = rid
        val = int(rid, 16)
        if val > max_by_type.get(rtype, 0):
            max_by_type[rtype] = val

    # Fallback type prefixes if a type has no existing entry at all
    default_prefix = {
        "color": 0x7F060000,
        "dimen": 0x7F070000,
        "drawable": 0x7F080000,
        "id": 0x7F0A0000,
        "layout": 0x7F0D0000,
        "string": 0x7F110000,
    }

    allocated: dict[tuple[str, str], str] = {}
    new_lines: list[str] = []
    for rtype, rname in items:
        key = (rtype, rname)
        if key in existing:
            allocated[key] = existing[key]
            continue
        next_val = max_by_type.get(rtype, default_prefix.get(rtype, 0x7F1F0000)) + 1
        max_by_type[rtype] = next_val
        hex_id = f"0x{next_val:08x}"
        existing[key] = hex_id
        allocated[key] = hex_id
        new_lines.append(f'    <public type="{rtype}" name="{rname}" id="{hex_id}" />')

    if new_lines:
        close_idx = text.rfind("</resources>")
        if close_idx == -1:
            raise RuntimeError(f"Malformed public.xml (missing </resources>): {public_xml}")
        text = text[:close_idx] + "\n".join(new_lines) + "\n" + text[close_idx:]
        public_xml.write_text(text, encoding="utf-8")

    return allocated


def _sync_r_class(r_file: Path, field_ids: dict[str, str]) -> int:
    """Ensure every `field_name:I = hex_id` exists with exact hex value in an R$*.smali file."""
    text = r_file.read_text(encoding="utf-8", errors="ignore")
    lines = text.splitlines()
    edits = 0

    existing_fields: dict[str, int] = {}
    for idx, ln in enumerate(lines):
        m = re.match(r"^\.field\s+public\s+static\s+(?:final\s+)?([A-Za-z0-9_]+):I\s*=\s*(0x[0-9a-fA-F]+)", ln.strip())
        if m:
            existing_fields[m.group(1)] = idx

    to_insert: list[str] = []
    for fname, hex_id in field_ids.items():
        desired = f".field public static final {fname}:I = {hex_id}"
        if fname in existing_fields:
            idx = existing_fields[fname]
            if lines[idx].strip() != desired:
                lines[idx] = desired
                edits += 1
        else:
            to_insert.append(desired)
            edits += 1

    if to_insert:
        # Insert before `# direct methods` or first `.method`
        insert_idx = len(lines)
        for idx, ln in enumerate(lines):
            st = ln.strip()
            if st.startswith("# direct methods") or st.startswith(".method "):
                insert_idx = idx
                break
        block = [""] + [item for f in to_insert for item in (f, "")]
        lines[insert_idx:insert_idx] = block

    if edits:
        r_file.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return edits


def _next_smali_classes_dir(dec_dir: Path) -> Path:
    max_num = 1
    for entry in dec_dir.iterdir():
        if entry.is_dir() and entry.name.startswith("smali_classes"):
            suffix = entry.name[len("smali_classes"):]
            if suffix.isdigit() and int(suffix) > max_num:
                max_num = int(suffix)
    return dec_dir / f"smali_classes{max_num + 1}"


def _copy_if_different(src: Path, dst: Path) -> int:
    dst.parent.mkdir(parents=True, exist_ok=True)
    if dst.is_file() and dst.read_bytes() == src.read_bytes():
        return 0
    shutil.copy2(src, dst)
    return 1


def patch_decompiled_plugin(
    dec_dir: Path,
    mode: str,
    template_dir: Path = DEFAULT_TEMPLATE_DIR,
) -> int:
    """Patch a decompiled MiuiSystemUIPlugin.apk tree in-place (`header_bar` or `full_mod`)."""
    if mode not in ("header_bar", "full_mod"):
        raise ValueError(f"Unsupported mode: {mode}")

    header_tpl = template_dir / "header_bar"
    full_tpl = template_dir / "full_mod"
    if not header_tpl.is_dir():
        raise FileNotFoundError(f"Missing header_bar template directory: {header_tpl}")

    total = 0
    public_xml = dec_dir / "res" / "values" / "public.xml"
    print(f"[INFO] [SystemUIPluginMod] Patching decompiled MiuiSystemUIPlugin (mode={mode})...")

    # ── Phase 1: Control Center Header Bar (Clock + Weather + ↻ / ⏻ / ⚙) ──
    layout_dst = dec_dir / "res" / "layout" / "device_controls_entry.xml"
    if _copy_if_different(header_tpl / "res" / "layout" / "device_controls_entry.xml", layout_dst):
        print("[INFO]   ✓ Patched res/layout/device_controls_entry.xml (Clock + Weather + ↻ / ⏻ / ⚙)")
        total += 1

    header_public_items: list[tuple[str, str]] = [("drawable", "ic_cc_settings")]
    if _copy_if_different(
        header_tpl / "res" / "drawable" / "ic_cc_settings.xml",
        dec_dir / "res" / "drawable" / "ic_cc_settings.xml",
    ):
        total += 1

    for base_icon in ("ic_reboot", "ic_shutdown"):
        dst_icon = dec_dir / "res" / "drawable" / f"{base_icon}.xml"
        if not dst_icon.is_file():
            shutil.copy2(header_tpl / "res" / "drawable" / f"{base_icon}.xml", dst_icon)
            header_public_items.append(("drawable", base_icon))
            total += 1

    weather_copied = 0
    for png in sorted((header_tpl / "assets" / "weather").glob("*.png")):
        weather_copied += _copy_if_different(png, dec_dir / "assets" / "weather" / png.name)
    if weather_copied:
        print(f"[INFO]   ✓ Installed {weather_copied} weather icon asset(s) into assets/weather/")
        total += weather_copied

    if public_xml.is_file():
        _allocate_public_ids(public_xml, header_public_items)

    # Inject header widget smali into fresh smali_classes<N+1> (only if not already present)
    if not find_smali_file(dec_dir, "htos/widget/PowerMenu.smali"):
        target_root = _next_smali_classes_dir(dec_dir)
        injected = 0
        for src in sorted((header_tpl / "smali").rglob("*.smali")):
            rel = src.relative_to(header_tpl / "smali")
            injected += _copy_if_different(src, target_root / rel)
        print(f"[INFO]   ✓ Injected {injected} header widget smali file(s) into {target_root.name}/")
        total += injected

    if mode == "header_bar":
        print(f"[INFO] [SystemUIPluginMod] header_bar complete ({total} edit(s))")
        return total

    # ── Phase 2: Full Native 3-Pill MiuiGlobalActionsDialog / SliderView Mod ──
    if not full_tpl.is_dir():
        raise FileNotFoundError(f"Missing full_mod template directory: {full_tpl}")

    # 2a. Colors, drawables, strings (EN/VI/ZH), dimens
    total += _ensure_xml_entries(dec_dir / "res" / "values" / "colors.xml", "color", FULL_MOD_COLORS)

    drw_copied = 0
    for drw_name in FULL_MOD_DRAWABLES:
        src_drw = full_tpl / "res" / "drawable" / f"{drw_name}.xml"
        dst_drw = dec_dir / "res" / "drawable" / f"{drw_name}.xml"
        drw_copied += _copy_if_different(src_drw, dst_drw)
    if drw_copied:
        print(f"[INFO]   ✓ Added {drw_copied} 3-Pill Extended Power Menu drawable(s)")
        total += drw_copied

    total += _ensure_xml_entries(dec_dir / "res" / "values" / "strings.xml", "string", FULL_MOD_STRINGS_EN)
    total += _ensure_xml_entries(dec_dir / "res" / "values-vi" / "strings.xml", "string", FULL_MOD_STRINGS_VI)
    if (dec_dir / "res" / "values-zh-rCN").is_dir():
        total += _ensure_xml_entries(dec_dir / "res" / "values-zh-rCN" / "strings.xml", "string", FULL_MOD_STRINGS_ZH)

    dimens_xml = dec_dir / "res" / "values" / "dimens.xml"
    if dimens_xml.is_file():
        dim_edits = _ensure_xml_entries(dimens_xml, "dimen", {"slider_margin_end": "40.0dip"}, overwrite_existing=True)
        if dim_edits:
            print("[INFO]   ✓ Adjusted slider_margin_end -> 40.0dip for 3-pill spacing")
            total += dim_edits

    # 2b. Allocate non-colliding public.xml IDs & sync R$drawable / R$string / R$color
    full_public_items: list[tuple[str, str]] = (
        [("color", k) for k in FULL_MOD_COLORS]
        + [("drawable", d) for d in FULL_MOD_DRAWABLES]
        + [("string", s) for s in FULL_MOD_STRINGS_EN]
    )
    allocated = _allocate_public_ids(public_xml, full_public_items)

    r_drw = find_smali_file(dec_dir, "com/android/systemui/miui/globalactions/R$drawable.smali")
    if r_drw:
        total += _sync_r_class(r_drw, {d: allocated[("drawable", d)] for d in FULL_MOD_DRAWABLES})
    r_str = find_smali_file(dec_dir, "com/android/systemui/miui/globalactions/R$string.smali")
    if r_str:
        total += _sync_r_class(r_str, {s: allocated[("string", s)] for s in FULL_MOD_STRINGS_EN})
    r_col = find_smali_file(dec_dir, "com/android/systemui/miui/globalactions/R$color.smali")
    if r_col:
        total += _sync_r_class(r_col, {c: allocated[("color", c)] for c in FULL_MOD_COLORS})

    # 2c. Install the 13 hardened MiuiGlobalActionsDialog / SliderView / Util smali classes
    existing_dialog = find_smali_file(dec_dir, "com/android/systemui/miui/globalactions/MiuiGlobalActionsDialog.smali")
    if existing_dialog:
        ga_dst_dir = existing_dialog.parent
    else:
        ga_dst_dir = _next_smali_classes_dir(dec_dir) / "com" / "android" / "systemui" / "miui" / "globalactions"

    ga_copied = 0
    for src_sm in sorted((full_tpl / "smali" / "com" / "android" / "systemui" / "miui" / "globalactions").glob("*.smali")):
        ga_copied += _copy_if_different(src_sm, ga_dst_dir / src_sm.name)
    if ga_copied:
        print(f"[INFO]   ✓ Installed {ga_copied} hardened 3-Pill globalactions smali file(s) into {ga_dst_dir.relative_to(dec_dir)}")
        total += ga_copied

    print(f"[INFO] [SystemUIPluginMod] full_mod complete ({total} edit(s))")
    return total


def _write_aligned_stored(zout: zipfile.ZipFile, zinfo: zipfile.ZipInfo, data: bytes, align: int) -> None:
    """Write a ZIP_STORED entry aligned to `align` bytes (4 for arsc/dex, 16384 for .so)."""
    cur_pos = zout.fp.tell()
    fname_len = len(zinfo.filename.encode("utf-8"))
    base_data_offset = cur_pos + 30 + fname_len
    rem = base_data_offset % align
    pad = (align - rem) % align
    new_info = zipfile.ZipInfo(filename=zinfo.filename, date_time=zinfo.date_time)
    new_info.compress_type = zipfile.ZIP_STORED
    new_info.external_attr = zinfo.external_attr
    new_info.extra = b"\x00" * pad
    zout.writestr(new_info, data, compress_type=zipfile.ZIP_STORED)


def _align_rebuilt_apk(built_apk: Path, orig_apk: Path, apk_out: Path) -> None:
    """Repack rebuilt APK ensuring resources.arsc & classes*.dex are STORED+4B aligned, .so 16KB aligned."""
    orig_compress: dict[str, int] = {}
    with zipfile.ZipFile(orig_apk, "r") as zo:
        for item in zo.infolist():
            orig_compress[item.filename] = item.compress_type

    apk_out.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(built_apk, "r") as zin, zipfile.ZipFile(apk_out, "w") as zout:
        for item in zin.infolist():
            name = item.filename
            data = zin.read(name)
            must_store = (
                name == "resources.arsc"
                or re.fullmatch(r"classes\d*\.dex", name) is not None
                or name.endswith(".so")
                or orig_compress.get(name) == zipfile.ZIP_STORED
            )
            if must_store:
                align = 16384 if name.endswith(".so") else 4
                _write_aligned_stored(zout, item, data, align=align)
            else:
                out_info = zipfile.ZipInfo(filename=name, date_time=item.date_time)
                out_info.compress_type = zipfile.ZIP_DEFLATED
                out_info.external_attr = item.external_attr
                zout.writestr(out_info, data, compress_type=zipfile.ZIP_DEFLATED)


def patch_systemui_plugin_apk(
    apk_in: Path,
    apk_out: Path,
    apktool_jar: Path,
    mode: str,
    template_dir: Path = DEFAULT_TEMPLATE_DIR,
) -> int:
    """Full end-to-end patcher for stock MiuiSystemUIPlugin.apk."""
    if not apk_in.is_file():
        raise FileNotFoundError(f"MiuiSystemUIPlugin.apk not found: {apk_in}")
    if not apktool_jar.is_file():
        raise FileNotFoundError(f"apktool.jar not found: {apktool_jar}")

    with tempfile.TemporaryDirectory(prefix="xiaomios_plugin_") as tmp:
        tmp_dir = Path(tmp)
        dec_dir = tmp_dir / "plugin_dec"
        built_apk = tmp_dir / "plugin_built.apk"

        print(f"[INFO] [SystemUIPluginMod] Decompiling {apk_in.name}...")
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "d", "-f", str(apk_in), "-o", str(dec_dir)],
            check=True,
        )

        edits = patch_decompiled_plugin(dec_dir, mode=mode, template_dir=template_dir)
        if edits == 0:
            shutil.copy2(apk_in, apk_out)
            return 0

        print(f"[INFO] [SystemUIPluginMod] Rebuilding {apk_in.name} (preserving original signature & manifest)...")
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "b", "-c", str(dec_dir), "-o", str(built_apk)],
            check=True,
        )

        _align_rebuilt_apk(built_apk, apk_in, apk_out)
        print(f"[INFO] [SystemUIPluginMod] ✓ Built {apk_out.name} (mode={mode}, 4B/16KB aligned, META-INF preserved)")
        return edits


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS MiuiSystemUIPlugin.apk Patcher")
    parser.add_argument("--mode", required=True, choices=["header_bar", "full_mod"])
    parser.add_argument("--dir", type=Path, help="Decompiled MiuiSystemUIPlugin directory (in-place mode)")
    parser.add_argument("--apk", type=Path, help="Input stock MiuiSystemUIPlugin.apk")
    parser.add_argument("--out", type=Path, help="Output patched MiuiSystemUIPlugin.apk")
    parser.add_argument("--apktool", type=Path, help="Path to apktool.jar")
    parser.add_argument("--template-dir", type=Path, default=DEFAULT_TEMPLATE_DIR)
    args = parser.parse_args()

    if args.dir:
        if not args.dir.is_dir():
            print(f"[ERROR] Directory not found: {args.dir}", file=sys.stderr)
            return 1
        patch_decompiled_plugin(args.dir, mode=args.mode, template_dir=args.template_dir)
        return 0

    if not args.apk or not args.out or not args.apktool:
        print("[ERROR] Either --dir or (--apk, --out, --apktool) must be provided", file=sys.stderr)
        return 1

    patch_systemui_plugin_apk(args.apk, args.out, args.apktool, mode=args.mode, template_dir=args.template_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
