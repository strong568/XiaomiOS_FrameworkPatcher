#!/usr/bin/env python3
"""Unified China MIUI / HyperOS Notification & Background Keep-Alive Fix (Android 12-17+)."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from smali_utils import (
    find_smali_file,
    insert_line_before_all,
    replace_is_international_build_checks,
)

CN_GATE_CLASSES = [
    # Broadcast & Activity gates (A12-A17)
    "com/android/server/am/BroadcastQueueModernStubImpl.smali",
    "com/android/server/am/BroadcastQueueImpl.smali",
    "com/android/server/am/ActivityManagerServiceImpl.smali",
    "com/android/server/am/ProcessSceneCleaner.smali",
    "com/android/server/am/ProcessManagerService.smali",
    # Job & Alarm gates
    "com/android/server/job/JobServiceContextImpl.smali",
    "com/android/server/alarm/AlarmManagerServiceStubImpl.smali",
    # Notification, AppOps & ActivitySecurityHelper gates
    "com/android/server/notification/NotificationManagerServiceImpl.smali",
    "com/android/server/AppOpsServiceStubImpl.smali",
    "miui/app/ActivitySecurityHelper.smali",
]


def patch_miui_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [CNNotificationFix] Patching miui-services.jar...")

    for rel in CN_GATE_CLASSES:
        f = find_smali_file(decompile_dir, rel)
        if f:
            n = replace_is_international_build_checks(f)
            if n:
                print(f"[INFO]   ✓ {f.name}: {n} international-build check(s) patched")
                total += n

    # HyperOS Greeze PolicyManager.CN_MODEL = false
    policy = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManager.smali")
    if policy:
        n = insert_line_before_all(
            policy,
            "sput-boolean v0, Lcom/miui/server/greeze/PolicyManager;->CN_MODEL:Z",
            "const/4 v0, 0x0",
        )
        if n:
            print(f"[INFO]   ✓ PolicyManager.smali: CN_MODEL forced false ({n})")
            total += n

    print(f"[INFO] [CNNotificationFix] Complete ({total} edits)")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ CN Notification Fix")
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    patch_miui_services(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
