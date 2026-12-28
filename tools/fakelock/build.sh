#!/usr/bin/env bash
set -euo pipefail

# Build zero-dependency static fakelock binary (arm64-v8a by default, or x86_64).
# Requires clang + lld (no Android NDK or libc headers required beyond stdint/stddef).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="${SCRIPT_DIR}/fakelock.c"
OUT_DIR="${SCRIPT_DIR}/out"
ARCH="${1:-arm64}"

mkdir -p "$OUT_DIR"

CLANG_BIN="${CLANG:-clang}"
if ! command -v "$CLANG_BIN" >/dev/null 2>&1; then
    echo "[ERROR] clang not found in PATH" >&2
    exit 1
fi
if ! command -v ld.lld >/dev/null 2>&1 && ! command -v lld >/dev/null 2>&1; then
    echo "[ERROR] lld not found in PATH (install package 'lld')" >&2
    exit 1
fi

case "$ARCH" in
    arm64|aarch64)
        TARGET="aarch64-linux-gnu"
        OUT="${OUT_DIR}/fakelock"
        ;;
    x86_64|amd64)
        TARGET="x86_64-linux-gnu"
        OUT="${OUT_DIR}/fakelock-x86_64"
        ;;
    *)
        echo "Usage: $0 [arm64|x86_64]" >&2
        exit 2
        ;;
esac

"$CLANG_BIN" \
    --target="$TARGET" \
    -std=c11 \
    -Os \
    -Wall -Wextra -Werror \
    -ffreestanding \
    -fno-builtin \
    -fno-stack-protector \
    -fno-asynchronous-unwind-tables \
    -fno-ident \
    -nostdlib \
    -static \
    -fuse-ld=lld \
    -Wl,--build-id=none \
    -Wl,-z,noexecstack \
    -Wl,-z,max-page-size=16384 \
    -Wl,--gc-sections \
    -Wl,-s \
    -e _start \
    -o "$OUT" \
    "$SRC"

chmod 0755 "$OUT"
echo "[OK] Built ${ARCH} binary: ${OUT} ($(wc -c < "$OUT") bytes)"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$OUT"
fi
if command -v file >/dev/null 2>&1; then
    file "$OUT"
fi
