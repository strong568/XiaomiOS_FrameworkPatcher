#!/usr/bin/env python3
"""Unified Gboard IME support patcher for China MIUI / HyperOS Android 12-17+."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from smali_utils import find_smali_file

SEARCH_PKG = "com.baidu.input_mi"
REPLACE_PKG = "com.google.android.inputmethod.latin"

MIUI_SERVICES_TARGETS = [
    "com/android/server/am/ActivityManagerServiceImpl$1.smali",
    "com/android/server/input/InputManagerServiceStubImpl.smali",
    "com/android/server/inputmethod/InputMethodManagerServiceImpl.smali",
    "com/android/server/wm/MiuiSplitInputMethodImpl.smali",
]

MIUI_FRAMEWORK_TARGETS = [
    "android/inputmethodservice/InputMethodServiceInjector.smali",
    "android/view/DisplayInfoInjector$2.smali",
    "miui/util/HapticFeedbackUtil.smali",
]


def patch_targets(decompile_dir: Path, targets: list[str]) -> int:
    total = 0
    for rel in targets:
        f = find_smali_file(decompile_dir, rel)
        if not f:
            continue
        text = f.read_text(encoding="utf-8", errors="ignore")
        if SEARCH_PKG in text:
            f.write_text(text.replace(SEARCH_PKG, REPLACE_PKG), encoding="utf-8")
            print(f"[INFO]   ✓ {f.name}: replaced {SEARCH_PKG} -> {REPLACE_PKG}")
            total += 1
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Gboard IME Support")
    parser.add_argument("--target", required=True, choices=["miui-services", "miui-framework"])
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    targets = MIUI_SERVICES_TARGETS if args.target == "miui-services" else MIUI_FRAMEWORK_TARGETS
    n = patch_targets(args.dir, targets)
    print(f"[INFO] [AddGboard] {args.target} complete ({n} file(s) updated)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
