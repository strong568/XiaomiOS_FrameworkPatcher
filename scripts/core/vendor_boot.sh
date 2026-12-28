#!/usr/bin/env bash
# scripts/core/vendor_boot.sh
# Patch vendor_boot.img header cmdline safely & idempotently using official magiskboot.
# Selected & hardened from remove_avb-ngz0pb.sh (fixes unanchored 'bootconfig' sed replacement).

MAGISK_APK_URL="${MAGISK_APK_URL:-https://github.com/topjohnwu/Magisk/releases/download/v31.1/Magisk-v31.1.apk}"
MAGISK_APK_SHA256="89cefac0a318afa39fb3880c45c87b036c05bc1ebf02a7a715b7f8d7c26ac6e7"

VENDOR_BOOT_DEFAULT_CMDLINE="androidboot.flash.locked=1 androidboot.verifiedbootstate=green androidboot.vbmeta.device_state=locked"

_vb_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

ensure_magiskboot() {
    local tools_dir="${TOOLS_DIR:-${PROJECT_ROOT:-$PWD}/tools}"
    mkdir -p "$tools_dir"

    if [ -n "${MAGISKBOOT_BIN:-}" ] && [ -x "$MAGISKBOOT_BIN" ]; then
        return 0
    fi
    if command -v magiskboot >/dev/null 2>&1; then
        MAGISKBOOT_BIN="$(command -v magiskboot)"
        return 0
    fi
    local cached="${tools_dir}/magiskboot"
    if [ -x "$cached" ] && [ -s "$cached" ]; then
        MAGISKBOOT_BIN="$cached"
        return 0
    fi

    local arch
    arch=$(uname -m)
    local apk_lib=""
    case "$arch" in
        x86_64|amd64) apk_lib="lib/x86_64/libmagiskboot.so" ;;
        aarch64|arm64) apk_lib="lib/arm64-v8a/libmagiskboot.so" ;;
        *)
            err "Unsupported host arch for auto-downloaded magiskboot: $arch (set MAGISKBOOT_BIN manually)"
            return 1
            ;;
    esac

    local tmp_apk="${tools_dir}/.magisk_v31.1.apk"
    rm -f "$tmp_apk"
    log "Downloading magiskboot (from official topjohnwu/Magisk v31.1)..."
    curl -fsSL -L -o "$tmp_apk" "$MAGISK_APK_URL" || {
        rm -f "$tmp_apk"
        err "Failed to download Magisk APK from $MAGISK_APK_URL"
        return 1
    }
    local got_sha
    got_sha=$(_vb_sha256 "$tmp_apk")
    if [ "$got_sha" != "$MAGISK_APK_SHA256" ]; then
        rm -f "$tmp_apk"
        err "SHA-256 mismatch for Magisk APK! Expected ${MAGISK_APK_SHA256}, got ${got_sha}"
        return 1
    fi

    unzip -p "$tmp_apk" "$apk_lib" > "$cached" || {
        rm -f "$tmp_apk" "$cached"
        err "Failed to extract $apk_lib from Magisk APK"
        return 1
    }
    rm -f "$tmp_apk"
    chmod +x "$cached"
    MAGISKBOOT_BIN="$cached"
    log "✓ Extracted magiskboot (${got_sha:0:12}...)"
    return 0
}

# Patch ONLY the '^cmdline=' line in an unpacked vendor_boot header file.
# Merges VENDOR_BOOT_DEFAULT_CMDLINE with optional extra_cmdline flags (extra overrides defaults).
patch_vendor_boot_header_cmdline() {
    local header_file="$1"
    local extra_cmdline="${2:-}"

    if [ ! -f "$header_file" ]; then
        err "vendor_boot header file not found: $header_file"
        return 1
    fi

    python3 - "$header_file" "$VENDOR_BOOT_DEFAULT_CMDLINE" "$extra_cmdline" <<'PY'
import sys
from pathlib import Path

header_path = Path(sys.argv[1])
default_flags = sys.argv[2].split()
extra_flags = sys.argv[3].split()

# Build ordered list of desired flags; extra overrides defaults by key (for key=val tokens).
desired_order = []
desired_map = {}
for tok in default_flags + extra_flags:
    key = tok.split("=", 1)[0] if "=" in tok else tok
    if key not in desired_map:
        desired_order.append(key)
    desired_map[key] = tok
desired_keys = set(desired_map.keys())
desired_tokens = [desired_map[k] for k in desired_order]

lines = header_path.read_text(encoding="utf-8", errors="ignore").splitlines()
found_cmdline = False
new_lines = []

for line in lines:
    if not line.strip():
        continue
    if line.startswith("cmdline="):
        found_cmdline = True
        raw_val = line[len("cmdline="):].strip()
        tokens = raw_val.split() if raw_val else []

        # Remove any existing occurrences of keys we are setting
        filtered = []
        for tok in tokens:
            key = tok.split("=", 1)[0] if "=" in tok else tok
            if key in desired_keys:
                continue
            filtered.append(tok)

        # Insert before literal 'bootconfig' token if present on the cmdline= line itself
        if "bootconfig" in filtered:
            idx = filtered.index("bootconfig")
            merged = filtered[:idx] + desired_tokens + filtered[idx:]
        else:
            merged = filtered + desired_tokens

        new_lines.append("cmdline=" + " ".join(merged))
    else:
        new_lines.append(line)

if not found_cmdline:
    new_lines.append("cmdline=" + " ".join(desired_tokens))

header_path.write_text("\n".join(new_lines) + "\n", encoding="utf-8")
PY
}

# Unpack vendor_boot.img, patch header cmdline, and repack to out_img.
# Optional 4th arg: path to write before/after cmdline diff report.
patch_vendor_boot_image() {
    local in_img="$1"
    local out_img="$2"
    local extra_cmdline="${3:-}"
    local report_file="${4:-}"

    if [ ! -f "$in_img" ]; then
        err "vendor_boot image not found: $in_img"
        return 1
    fi

    ensure_magiskboot || return 1

    local work
    work=$(mktemp -d "${WORK_DIR:-/tmp}/vb_patch.XXXXXX")
    local orig_img_abs out_img_abs
    orig_img_abs=$(realpath "$in_img")
    out_img_abs=$(realpath -m "$out_img")
    mkdir -p "$(dirname "$out_img_abs")"

    cp -f "$orig_img_abs" "$work/vendor_boot.img"

    local before_line="" after_line=""
    if ! (
        cd "$work" || exit 1
        "$MAGISKBOOT_BIN" unpack -h vendor_boot.img
    ); then
        rm -rf "$work"
        err "magiskboot unpack failed for $in_img"
        return 1
    fi

    if [ ! -f "$work/header" ]; then
        rm -rf "$work"
        err "magiskboot did not produce header file for $in_img"
        return 1
    fi

    before_line=$(grep "^cmdline=" "$work/header" || true)
    patch_vendor_boot_header_cmdline "$work/header" "$extra_cmdline" || {
        rm -rf "$work"
        return 1
    }
    after_line=$(grep "^cmdline=" "$work/header" || true)

    if ! (
        cd "$work" || exit 1
        "$MAGISKBOOT_BIN" repack vendor_boot.img new-vendor_boot.img
    ); then
        rm -rf "$work"
        err "magiskboot repack failed for $in_img"
        return 1
    fi

    if [ ! -s "$work/new-vendor_boot.img" ]; then
        rm -rf "$work"
        err "magiskboot repack did not produce new-vendor_boot.img"
        return 1
    fi

    mv -f "$work/new-vendor_boot.img" "$out_img_abs"
    rm -rf "$work"

    if [ -n "$report_file" ]; then
        mkdir -p "$(dirname "$report_file")"
        {
            echo "BEFORE: ${before_line}"
            echo "AFTER:  ${after_line}"
        } > "$report_file"
    fi

    log "✓ Patched vendor_boot.img -> $(basename "$out_img_abs")"
    log "  BEFORE: ${before_line}"
    log "  AFTER:  ${after_line}"
    return 0
}
