#!/usr/bin/env python3
"""NativeForgeRom (NFR) x86_64/Linux Smali Patcher & DEX Injector (HyperOS 2/3/4 | Android 15-17+).

Replaces the ARM64-only Termux binaries (wdexsearcher/wdexupdater/wsmali) from
ahmadwael/NativeForgeRom with register-agnostic, line-number-agnostic, idempotent
Python patching compatible with GitHub Actions ubuntu-latest and this repo's apktool pipeline.

Attribution (FrameworkForgePatcher Non-Commercial Attribution License):
  - NativeForgeRom — developed by Ahmad Wael: https://github.com/ahmadwael/NativeForgeRom
  - Based on FrameworkForgePatcher — created by Jefino9488: https://github.com/Jefino9488/FrameworkForgePatcher
"""

from __future__ import annotations

import argparse
import re
import shutil
import sys
import zipfile
from pathlib import Path
from typing import List, Optional, Tuple

from smali_utils import _is_abstract_or_native, _iter_method_spans, _method_matches, find_smali_file

NFR_HOOK = "Landroid/security/NativeForge/NativeForgeHook;"

BUILD_NULL_FIELDS = (
    "BRAND",
    "DEVICE",
    "FINGERPRINT",
    "HARDWARE",
    "ID",
    "MANUFACTURER",
    "MODEL",
    "PRODUCT",
    "TAGS",
    "TYPE",
    "USER",
    "BRAND_FOR_ATTESTATION",
    "DEVICE_FOR_ATTESTATION",
    "MANUFACTURER_FOR_ATTESTATION",
    "MODEL_FOR_ATTESTATION",
    "PRODUCT_FOR_ATTESTATION",
)

BUILD_VERSION_NONFINAL_FIELDS = (
    "DEVICE_INITIAL_SDK_INT",
    "INCREMENTAL",
    "RELEASE",
    "RELEASE_OR_CODENAME",
    "RELEASE_OR_PREVIEW_DISPLAY",
    "SECURITY_PATCH",
)


def _count_param_regs(header: str) -> int:
    m = re.search(r"\(([^)]*)\)", header)
    if not m:
        return 1
    desc = m.group(1)
    regs = 0 if "static" in header.split() else 1
    i = 0
    while i < len(desc):
        ch = desc[i]
        if ch in ("J", "D"):
            regs += 2
            i += 1
        elif ch == "L":
            end = desc.find(";", i)
            if end == -1:
                break
            regs += 1
            i = end + 1
        elif ch == "[":
            while i < len(desc) and desc[i] == "[":
                i += 1
            if i < len(desc) and desc[i] == "L":
                end = desc.find(";", i)
                if end == -1:
                    break
                i = end + 1
            else:
                i += 1
            regs += 1
        else:
            regs += 1
            i += 1
    return regs


def _find_insert_pos(
    lines: List[str], start: int, end: int, header: str, min_locals: int
) -> Optional[Tuple[int, int]]:
    reg_idx = None
    is_registers = False
    reg_count = 0
    param_regs = _count_param_regs(header)

    for j in range(start + 1, min(start + 20, end)):
        m = re.match(r"^\s*\.(locals|registers)\s+(\d+)\s*$", lines[j])
        if m:
            reg_idx = j
            is_registers = m.group(1) == "registers"
            reg_count = int(m.group(2))
            break

    if reg_idx is None:
        return None

    if is_registers:
        cur_locals = max(0, reg_count - param_regs)
        if cur_locals < min_locals:
            lines[reg_idx] = f"    .registers {param_regs + min_locals}"
            cur_locals = min_locals
    else:
        cur_locals = reg_count
        if cur_locals < min_locals:
            lines[reg_idx] = f"    .locals {min_locals}"
            cur_locals = min_locals

    insert_at = reg_idx + 1
    in_ann = False
    while insert_at < end:
        cur = lines[insert_at].strip()
        if cur.startswith(".annotation "):
            in_ann = True
        elif in_ann:
            if cur.startswith(".end annotation"):
                in_ann = False
        elif (
            cur.startswith(".param ")
            or cur.startswith(".end param")
            or cur.startswith(".prologue")
            or cur == ""
        ):
            pass
        else:
            break
        insert_at += 1
    return insert_at, cur_locals


def _inject_prologue(
    file_path: Path, target_sig: str, snippet: List[str], marker: str, min_locals: int = 1
) -> int:
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if marker in text:
        return 0
    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if _method_matches(h, target_sig) and not _is_abstract_or_native(h):
            pos = _find_insert_pos(lines, s, e, h, min_locals=min_locals)
            if pos is None:
                continue
            insert_at, _ = pos
            lines[insert_at:insert_at] = snippet
            changed += 1
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_activity_thread(fp: Path) -> int:
    text = fp.read_text(encoding="utf-8", errors="ignore")
    if f"{NFR_HOOK}->init(Ljava/lang/Object;)V" in text:
        return 0
    lines = text.splitlines()
    pat = re.compile(
        r"^(\s*)iput-object\s+([vp]\d+),\s*[vp]\d+,\s*Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread\$AppBindData;\s*$"
    )
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not _method_matches(h, "handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V"):
            continue
        for idx in range(s + 1, e):
            m = pat.match(lines[idx])
            if m:
                indent, reg = m.group(1), m.group(2)
                lines.insert(idx + 1, f"{indent}invoke-static {{{reg}}}, {NFR_HOOK}->init(Ljava/lang/Object;)V")
                changed += 1
                break
    if changed:
        fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_keystore_spi(fp: Path) -> int:
    text = fp.read_text(encoding="utf-8", errors="ignore")
    lines = text.splitlines()
    changed = 0

    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if _is_abstract_or_native(h):
            continue
        if _method_matches(h, "engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;"):
            body = "\n".join(lines[s : e + 1])
            if "buildCertificateChainWhenRequired" in body:
                continue
            aput_indices: List[Tuple[int, str, str]] = []
            for idx in range(s + 1, e):
                m = re.match(r"^(\s*)aput-object\s+[vp]\d+,\s*([vp]\d+),\s*[vp]\d+\s*$", lines[idx])
                if m:
                    aput_indices.append((idx, m.group(1), m.group(2)))
            if aput_indices:
                # Hook after the 2nd aput-object when present (matches NFR leaf+chain layout), else 1st
                target_idx, indent, arr_reg = aput_indices[1] if len(aput_indices) >= 2 else aput_indices[0]
                hook = [
                    f"{indent}invoke-static {{p0, p1, {arr_reg}}}, {NFR_HOOK}->buildCertificateChainWhenRequired(Ljava/lang/Object;Ljava/lang/String;[Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;",
                    f"{indent}move-result-object {arr_reg}",
                ]
                lines[target_idx + 1 : target_idx + 1] = hook
                changed += 1
        elif _method_matches(h, "engineGetCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;"):
            body = "\n".join(lines[s : e + 1])
            if "cond_nfr_cert" in body:
                continue
            pos = _find_insert_pos(lines, s, e, h, min_locals=2)
            if pos is None:
                continue
            insert_at, _ = pos
            hook = [
                "    invoke-virtual/range {p0 .. p1}, Landroid/security/keystore2/AndroidKeyStoreSpi;->engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_cert",
                "    array-length v1, v0",
                "    if-eqz v1, :cond_nfr_cert",
                "    const/4 v1, 0x0",
                "    aget-object v0, v0, v1",
                "    return-object v0",
                "    :cond_nfr_cert",
            ]
            lines[insert_at:insert_at] = hook
            changed += 1

    if changed:
        fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_build_a17(dec_dir: Path) -> int:
    changed = 0
    build_fp = find_smali_file(dec_dir, "android/os/Build.smali")
    if build_fp:
        lines = build_fp.read_text(encoding="utf-8", errors="ignore").splitlines()
        b_changed = 0
        field_pat = re.compile(r"^(\s*\.field\s+public\s+static\s+)final\s+((?:whitelist|blacklist)\s+)?([A-Z0-9_]+):(Ljava/lang/String;|J)(?:\s*=.*)?$")
        for i, line in enumerate(lines):
            m = field_pat.match(line)
            if not m:
                continue
            prefix, vis, name, ftype = m.group(1), m.group(2) or "", m.group(3), m.group(4)
            if ftype == "Ljava/lang/String;" and name in BUILD_NULL_FIELDS:
                new_line = f"{prefix}{vis}{name}:Ljava/lang/String; = null"
            elif ftype == "J" and name == "TIME":
                new_line = f"{prefix}{vis}{name}:J = 0x0L"
            else:
                continue
            if new_line != line:
                lines[i] = new_line
                b_changed += 1
        if b_changed:
            build_fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
            print(f"[INFO]   ✓ Build.smali: definalized {b_changed} field(s) for A17+")
            changed += b_changed

    ver_fp = find_smali_file(dec_dir, "android/os/Build$VERSION.smali")
    if ver_fp:
        lines = ver_fp.read_text(encoding="utf-8", errors="ignore").splitlines()
        v_changed = 0
        ver_pat = re.compile(r"^(\s*\.field\s+public\s+static\s+)final\s+((?:whitelist|blacklist)\s+)?([A-Z0-9_]+:[^=\s]+)(.*)$")
        for i, line in enumerate(lines):
            m = ver_pat.match(line)
            if not m:
                continue
            prefix, vis, sig_part, tail = m.group(1), m.group(2) or "", m.group(3), m.group(4)
            name = sig_part.split(":", 1)[0]
            if name in BUILD_VERSION_NONFINAL_FIELDS:
                new_line = f"{prefix}{vis}{sig_part}{tail}"
                if new_line != line:
                    lines[i] = new_line
                    v_changed += 1
        if v_changed:
            ver_fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
            print(f"[INFO]   ✓ Build$VERSION.smali: definalized {v_changed} field(s) for A17+")
            changed += v_changed
    return changed


def patch_framework(dec_dir: Path, api_level: int = 36) -> int:
    total = 0
    print(f"[INFO] [NFR] Patching framework.jar smali (API {api_level})...")

    at = find_smali_file(dec_dir, "android/app/ActivityThread.smali")
    if at:
        n = _patch_activity_thread(at)
        if n:
            print(f"[INFO]   ✓ ActivityThread.handleBindApplication -> NativeForgeHook.init ({n})")
            total += n

    apm = find_smali_file(dec_dir, "android/app/ApplicationPackageManager.smali")
    if apm:
        n = _inject_prologue(
            apm,
            "hasSystemFeature(Ljava/lang/String;I)Z",
            [
                f"    invoke-static {{p1, p2}}, {NFR_HOOK}->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_hsf",
                "    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z",
                "    move-result v0",
                "    return v0",
                "    :cond_nfr_hsf",
            ],
            "cond_nfr_hsf",
            min_locals=1,
        )
        if n:
            print(f"[INFO]   ✓ ApplicationPackageManager.hasSystemFeature hooked ({n})")
            total += n

    sp = find_smali_file(dec_dir, "android/os/SystemProperties.smali")
    if sp:
        sp_edits = 0
        sp_edits += _inject_prologue(
            sp,
            "get(Ljava/lang/String;)Ljava/lang/String;",
            [
                f"    invoke-static {{p0}}, {NFR_HOOK}->onGetProperty(Ljava/lang/String;)Ljava/lang/String;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_sp1",
                "    return-object v0",
                "    :cond_nfr_sp1",
            ],
            "cond_nfr_sp1",
            min_locals=1,
        )
        sp_edits += _inject_prologue(
            sp,
            "get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
            [
                f"    invoke-static {{p0, p1}}, {NFR_HOOK}->onGetProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_sp2",
                "    return-object v0",
                "    :cond_nfr_sp2",
            ],
            "cond_nfr_sp2",
            min_locals=1,
        )
        sp_edits += _inject_prologue(
            sp,
            "getBoolean(Ljava/lang/String;Z)Z",
            [
                f"    invoke-static {{p0, p1}}, {NFR_HOOK}->onGetBooleanProperty(Ljava/lang/String;Z)Ljava/lang/Boolean;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_sp3",
                "    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z",
                "    move-result v0",
                "    return v0",
                "    :cond_nfr_sp3",
            ],
            "cond_nfr_sp3",
            min_locals=1,
        )
        sp_edits += _inject_prologue(
            sp,
            "getInt(Ljava/lang/String;I)I",
            [
                f"    invoke-static {{p0, p1}}, {NFR_HOOK}->onGetIntProperty(Ljava/lang/String;I)Ljava/lang/Integer;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_sp4",
                "    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I",
                "    move-result v0",
                "    return v0",
                "    :cond_nfr_sp4",
            ],
            "cond_nfr_sp4",
            min_locals=1,
        )
        if sp_edits:
            print(f"[INFO]   ✓ SystemProperties hooked ({sp_edits} overload(s))")
            total += sp_edits

    kpg = find_smali_file(dec_dir, "android/security/keystore2/AndroidKeyStoreKeyPairGeneratorSpi.smali")
    if kpg:
        n = _inject_prologue(
            kpg,
            "generateKeyPair()Ljava/security/KeyPair;",
            [
                f"    invoke-static {{p0}}, {NFR_HOOK}->createSoftwareKeyPair(Ljava/lang/Object;)Ljava/security/KeyPair;",
                "    move-result-object v0",
                "    if-eqz v0, :cond_nfr_kp",
                "    return-object v0",
                "    :cond_nfr_kp",
            ],
            "cond_nfr_kp",
            min_locals=1,
        )
        if n:
            print(f"[INFO]   ✓ AndroidKeyStoreKeyPairGeneratorSpi.generateKeyPair hooked ({n})")
            total += n

    ks = find_smali_file(dec_dir, "android/security/keystore2/AndroidKeyStoreSpi.smali")
    if ks:
        n = _patch_keystore_spi(ks)
        if n:
            print(f"[INFO]   ✓ AndroidKeyStoreSpi chain/cert hooks applied ({n})")
            total += n

    if api_level >= 37:
        total += _patch_build_a17(dec_dir)

    print(f"[INFO] [NFR] framework.jar complete ({total} edit(s))")
    return total


def _patch_computer_engine(fp: Path) -> int:
    text = fp.read_text(encoding="utf-8", errors="ignore")
    if "shouldHideApp(ILjava/lang/String;)Z" in text:
        return 0
    lines = text.splitlines()
    changed = 0
    inv_pat = re.compile(
        r"^\s*invoke-virtual\s+\{[vp]\d+,\s*[vp]\d+,\s*([vp]\d+)\},\s*Lcom/android/server/pm/ComputerEngine;->isCallerSameApp\(Ljava/lang/String;I\)Z\s*$"
    )
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not _method_matches(
            h,
            "shouldFilterApplication(Lcom/android/server/pm/pkg/PackageStateInternal;ILandroid/content/ComponentName;IIZZ)Z",
        ):
            continue
        for idx in range(s + 1, e):
            m = inv_pat.match(lines[idx])
            if not m:
                continue
            uid_reg = m.group(1)
            # Match: move-result vRes -> if-eqz vRes, :lbl -> return vRes -> :lbl
            res_reg = None
            target_lbl = None
            lbl_idx = None
            for k in range(idx + 1, min(idx + 10, e)):
                st = lines[k].strip()
                if res_reg is None:
                    mr = re.match(r"^move-result\s+([vp]\d+)$", st)
                    if mr:
                        res_reg = mr.group(1)
                    continue
                if target_lbl is None:
                    mi = re.match(rf"^if-eqz\s+{re.escape(res_reg)},\s*(:[a-zA-Z0-9_]+)$", st)
                    if mi:
                        target_lbl = mi.group(1)
                    continue
                if st == target_lbl:
                    lbl_idx = k
                    break
            if res_reg and target_lbl and lbl_idx is not None:
                indent = re.match(r"^\s*", lines[lbl_idx]).group(0)
                hook = [
                    f"{indent}invoke-interface/range {{p1 .. p1}}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPackageName()Ljava/lang/String;",
                    f"{indent}move-result-object {res_reg}",
                    f"{indent}if-eqz {res_reg}, :cond_nfr_hma",
                    f"{indent}invoke-static {{{uid_reg}, {res_reg}}}, {NFR_HOOK}->shouldHideApp(ILjava/lang/String;)Z",
                    f"{indent}move-result {res_reg}",
                    f"{indent}if-eqz {res_reg}, :cond_nfr_hma",
                    f"{indent}const/4 {res_reg}, 0x1",
                    f"{indent}return {res_reg}",
                    f"{indent}:cond_nfr_hma",
                ]
                lines[lbl_idx + 1 : lbl_idx + 1] = hook
                changed += 1
                break
    if changed:
        fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_wms_capture_display(fp: Path) -> int:
    text = fp.read_text(encoding="utf-8", errors="ignore")
    if "cond_nfr_cap" in text:
        return 0
    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not _method_matches(h, "captureDisplay"):
            continue
        for idx in range(s + 1, e):
            if "Lcom/android/server/wm/WindowManagerServiceStub;->notAllowCaptureDisplay(" in lines[idx]:
                for k in range(idx + 1, min(idx + 5, e)):
                    mr = re.match(r"^(\s*)move-result\s+([vp]\d+)$", lines[k])
                    if mr:
                        indent, reg = mr.group(1), mr.group(2)
                        # Zero extra registers: only check toggle when capture would be blocked (reg != 0)
                        hook = [
                            f"{indent}if-eqz {reg}, :cond_nfr_cap",
                            f"{indent}invoke-static {{}}, {NFR_HOOK}->isDisableSecureWindowEnabled()Z",
                            f"{indent}move-result {reg}",
                            f"{indent}xor-int/lit8 {reg}, {reg}, 0x1",
                            f"{indent}:cond_nfr_cap",
                        ]
                        lines[k + 1 : k + 1] = hook
                        changed += 1
                        break
                if changed:
                    break
    if changed:
        fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def patch_services(dec_dir: Path, disable_secure_flag: bool = True) -> int:
    total = 0
    print(f"[INFO] [NFR] Patching services.jar smali (disable_secure_flag={disable_secure_flag})...")

    ce = find_smali_file(dec_dir, "com/android/server/pm/ComputerEngine.smali")
    if ce:
        n = _patch_computer_engine(ce)
        if n:
            print(f"[INFO]   ✓ ComputerEngine.shouldFilterApplication -> NativeForgeHook.shouldHideApp ({n})")
            total += n

    if disable_secure_flag:
        dpc = find_smali_file(dec_dir, "com/android/server/devicepolicy/DevicePolicyCacheImpl.smali")
        if dpc:
            n = _inject_prologue(
                dpc,
                "isScreenCaptureAllowed(I)Z",
                [
                    f"    invoke-static {{}}, {NFR_HOOK}->isDisableSecureWindowEnabled()Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_nfr_dpc",
                    "    const/4 v0, 0x1",
                    "    return v0",
                    "    :cond_nfr_dpc",
                ],
                "cond_nfr_dpc",
                min_locals=1,
            )
            if n:
                print(f"[INFO]   ✓ DevicePolicyCacheImpl.isScreenCaptureAllowed hooked ({n})")
                total += n

        wms = find_smali_file(dec_dir, "com/android/server/wm/WindowManagerService.smali")
        if wms:
            n = _patch_wms_capture_display(wms)
            if n:
                print(f"[INFO]   ✓ WindowManagerService.captureDisplay hooked ({n})")
                total += n

        ws = find_smali_file(dec_dir, "com/android/server/wm/WindowState.smali")
        if ws:
            n1 = _inject_prologue(
                ws,
                "isSecureLocked()Z",
                [
                    f"    invoke-static {{}}, {NFR_HOOK}->isDisableSecureWindowEnabled()Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_nfr_ws_is",
                    "    const/4 v0, 0x0",
                    "    return v0",
                    "    :cond_nfr_ws_is",
                ],
                "cond_nfr_ws_is",
                min_locals=1,
            )
            n2 = _inject_prologue(
                ws,
                "setSecureLocked",
                [
                    f"    invoke-static {{}}, {NFR_HOOK}->isDisableSecureWindowEnabled()Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_nfr_ws_set",
                    "    return-void",
                    "    :cond_nfr_ws_set",
                ],
                "cond_nfr_ws_set",
                min_locals=1,
            )
            if n1 or n2:
                print(f"[INFO]   ✓ WindowState secure hooks applied (isSecureLocked={n1}, setSecureLocked={n2})")
                total += n1 + n2

    print(f"[INFO] [NFR] services.jar complete ({total} edit(s))")
    return total


def _write_aligned_stored(zout: zipfile.ZipFile, name: str, data: bytes, align: int = 4) -> None:
    zinfo = zipfile.ZipInfo(filename=name, date_time=(2026, 1, 1, 0, 0, 0))
    zinfo.compress_type = zipfile.ZIP_STORED
    header_offset = zout.fp.tell()
    base_data_offset = header_offset + 30 + len(name.encode("utf-8"))
    pad = (align - (base_data_offset % align)) % align
    if pad:
        zinfo.extra = b"\x00" * pad
    zout.writestr(zinfo, data, compress_type=zipfile.ZIP_STORED)


def inject_new_dex(jar_path: Path, dex_path: Path) -> str:
    """Append `dex_path` as a new `classes<N+1>.dex` (4-byte aligned STORED) into `jar_path`."""
    if not jar_path.is_file():
        raise FileNotFoundError(f"JAR not found: {jar_path}")
    if not dex_path.is_file():
        raise FileNotFoundError(f"DEX not found: {dex_path}")

    dex_bytes = dex_path.read_bytes()
    if not dex_bytes.startswith(b"dex\n"):
        raise ValueError(f"Invalid DEX magic in {dex_path}")

    tmp_jar = jar_path.with_suffix(".jar.nfr_tmp")
    with zipfile.ZipFile(jar_path, "r") as zin:
        max_idx = 1
        already_same = False
        for name in zin.namelist():
            m = re.fullmatch(r"classes(\d*)\.dex", name)
            if m:
                idx = int(m.group(1)) if m.group(1) else 1
                if idx > max_idx:
                    max_idx = idx
                if zin.read(name) == dex_bytes:
                    already_same = True
                    new_name = name
        if already_same:
            print(f"[INFO] [NFR] {dex_path.name} already present as {new_name} in {jar_path.name}")
            return new_name

        new_name = f"classes{max_idx + 1}.dex"
        with zipfile.ZipFile(tmp_jar, "w") as zout:
            for item in zin.infolist():
                raw = zin.read(item.filename)
                if item.compress_type == zipfile.ZIP_STORED:
                    _write_aligned_stored(zout, item.filename, raw, align=4)
                else:
                    out_info = zipfile.ZipInfo(filename=item.filename, date_time=item.date_time)
                    out_info.compress_type = item.compress_type
                    out_info.external_attr = item.external_attr
                    zout.writestr(out_info, raw, compress_type=item.compress_type)
            _write_aligned_stored(zout, new_name, dex_bytes, align=4)

    shutil.move(str(tmp_jar), str(jar_path))
    print(f"[INFO] [NFR] ✓ Injected {dex_path.name} -> {jar_path.name}/{new_name}")
    return new_name


def main() -> int:
    parser = argparse.ArgumentParser(description="NativeForgeRom (NFR) Smali Patcher & DEX Injector")
    parser.add_argument("--target", required=True, choices=["framework", "services", "inject-dex"])
    parser.add_argument("--dir", type=Path, help="Decompiled smali directory")
    parser.add_argument("--api", type=int, default=36, help="Android API level (default: 36)")
    parser.add_argument("--disable-secure-flag", action="store_true", help="Apply NFR toggleable secure-window hooks")
    parser.add_argument("--jar", type=Path, help="Target JAR for --target inject-dex")
    parser.add_argument("--dex", type=Path, help="DEX file to append for --target inject-dex")
    args = parser.parse_args()

    if args.target == "framework":
        if not args.dir or not args.dir.is_dir():
            print(f"[ERROR] Decompile dir required/missing: {args.dir}", file=sys.stderr)
            return 1
        patch_framework(args.dir, api_level=args.api)
    elif args.target == "services":
        if not args.dir or not args.dir.is_dir():
            print(f"[ERROR] Decompile dir required/missing: {args.dir}", file=sys.stderr)
            return 1
        patch_services(args.dir, disable_secure_flag=args.disable_secure_flag)
    elif args.target == "inject-dex":
        if not args.jar or not args.dex:
            print("[ERROR] --jar and --dex are required for --target inject-dex", file=sys.stderr)
            return 1
        inject_new_dex(args.jar, args.dex)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
