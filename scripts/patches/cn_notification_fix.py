#!/usr/bin/env python3
"""Unified China MIUI / HyperOS Notification & FCM Push Fix (Android 12-17+).

Supports two modes:
  - fcm_surgical (default for CN ROMs, inspired by biplobsd/fcm_notification_fix v1.5):
      * Neutralizes GreezeManagerService.triggerGMSLimitAction() (GMS quick-freeze)
      * Forces GreezeManagerService.isGmsApp() -> false (screen-off GMS thaw)
      * Injects GMS freeze shield into AurogonFilterManager.filter() (mContinueReason=64, returns false)
      * Bypasses IS_INTERNATIONAL_BUILD gates in BroadcastQueue*, AlarmManagerServiceStubImpl,
        NotificationManagerServiceImpl, ActivityManagerServiceImpl, AppOpsServiceStubImpl, etc.
      * PRESERVES PolicyManager.CN_MODEL=true so HyperOS kernel cgroup freezer keeps saving battery
        for non-messaging apps while keeping GMS/FCM unthrottled.
  - standard:
      * Applies all IS_INTERNATIONAL_BUILD bypasses + forces PolicyManager.CN_MODEL = false.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from smali_utils import (
    find_smali_file,
    force_method_return_const,
    force_method_return_void,
    insert_line_before_all,
    replace_is_international_build_checks,
)

CN_GATE_CLASSES = [
    # Broadcast & Activity gates (A12-A17)
    "com/android/server/am/BroadcastQueueModernStubImpl.smali",
    "com/android/server/am/BroadcastQueueImpl.smali",
    "com/android/server/am/ActivityManagerServiceImpl.smali",
    "com/android/server/am/AutoStartManagerServiceStubImpl.smali",
    "com/android/server/am/ProcessSceneCleaner.smali",
    "com/android/server/am/ProcessManagerService.smali",
    "com/android/server/am/ProcessPolicy.smali",
    # Job, Alarm, Doze & WakePath gates
    "com/android/server/job/JobServiceContextImpl.smali",
    "com/android/server/alarm/AlarmManagerServiceStubImpl.smali",
    "com/android/server/DeviceIdleControllerStubImpl.smali",
    "com/android/server/WakePathChecker.smali",
    # Notification, AppOps, Greeze & ActivitySecurityHelper gates
    "com/android/server/notification/NotificationManagerServiceImpl.smali",
    "com/android/server/AppOpsServiceStubImpl.smali",
    "com/android/server/am/AppOpsServiceState.smali",
    "com/miui/server/greeze/GreezeManagerService.smali",
    "miui/app/ActivitySecurityHelper.smali",
]


def _force_field_sput_false(file_path: Path, field_ref: str) -> int:
    """Register-agnostically insert `const/4 <reg>, 0x0` before `sput-boolean <reg>, <field_ref>`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    out: list[str] = []
    changed = 0
    pat = re.compile(rf"^sput-boolean\s+([vp]\d+),\s*{re.escape(field_ref)}$")
    for line in lines:
        m = pat.match(line.strip())
        if m:
            reg = m.group(1)
            opcode = "const/4" if int(reg[1:]) < 16 else "const/16"
            const_line = f"{opcode} {reg}, 0x0"
            prev_nonblank = ""
            for prev in reversed(out):
                if prev.strip():
                    prev_nonblank = prev.strip()
                    break
            if prev_nonblank != const_line:
                indent = re.match(r"^\s*", line).group(0)
                out.append(f"{indent}{const_line}")
                changed += 1
        out.append(line)
    if changed:
        file_path.write_text("\n".join(out) + "\n", encoding="utf-8")
    return changed


def _force_field_sget_const(file_path: Path, field_ref: str, value: int) -> int:
    """Register-agnostically replace `sget-boolean <reg>, <field_ref>` with `const/4 <reg>, 0x<value>`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    pat = re.compile(rf"^sget-boolean\s+([vp]\d+),\s*{re.escape(field_ref)}$")
    for i, line in enumerate(lines):
        m = pat.match(line.strip())
        if m:
            reg = m.group(1)
            indent = re.match(r"^\s*", line).group(0)
            opcode = "const/4" if int(reg[1:]) < 16 else "const/16"
            lines[i] = f"{indent}{opcode} {reg}, 0x{value:x}"
            changed += 1
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_domestic_defer_broadcast(file_path: Path) -> int:
    """Bypass DomesticPolicyManager.CN_DEFER_BROADCAST lookup (HyperOS 4 / A17, register-agnostic)."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    i = 0
    while i < len(lines):
        if "DomesticPolicyManager;->CN_DEFER_BROADCAST:Ljava/util/List;" in lines[i]:
            for k in range(1, 10):
                if i + k >= len(lines):
                    break
                st = lines[i + k].strip()
                if "Ljava/util/List;->contains(" in st and st.startswith("invoke-"):
                    for j in range(1, 5):
                        if i + k + j >= len(lines):
                            break
                        m = re.match(r"^move-result\s+([vp]\d+)$", lines[i + k + j].strip())
                        if m:
                            reg = m.group(1)
                            indent = re.match(r"^\s*", lines[i + k + j]).group(0)
                            const_line = f"{indent}const/4 {reg}, 0x0"
                            nxt = ""
                            for x in range(i + k + j + 1, min(i + k + j + 4, len(lines))):
                                if lines[x].strip():
                                    nxt = lines[x].strip()
                                    break
                            if nxt != const_line.strip():
                                lines.insert(i + k + j + 1, const_line)
                                changed += 1
                            break
                    break
        i += 1
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _inject_aurogon_gms_shield(file_path: Path) -> int:
    """Inject GMS CANNOT_FREEZE shield into AurogonFilterManager.filter(ILjava/lang/String;I)Z."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_gms_shield" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    i = 0
    while i < len(lines):
        st = lines[i].strip()
        if (
            st.startswith(".method ")
            and " filter(ILjava/lang/String;I)Z" in st
            and "abstract" not in st.split()
            and "native" not in st.split()
        ):
            # Find .locals / .registers line inside method header
            reg_idx = None
            is_registers = False
            reg_count = 0
            for j in range(i + 1, min(i + 15, len(lines))):
                m = re.match(r"^\s*\.(locals|registers)\s+(\d+)\s*$", lines[j])
                if m:
                    reg_idx = j
                    is_registers = m.group(1) == "registers"
                    reg_count = int(m.group(2))
                    break
                if lines[j].strip().startswith(".end method"):
                    break

            if reg_idx is not None:
                # Ensure at least 1 local register (v0) is available safely:
                # For instance method filter(I, String, I), param regs = 4 (p0..p3)
                if is_registers and reg_count < 5:
                    lines[reg_idx] = f"    .registers 5"
                elif not is_registers and reg_count < 1:
                    lines[reg_idx] = f"    .locals 1"

                # Insert after any .param / .annotation preamble right after .locals/.registers
                insert_at = reg_idx + 1
                in_ann = False
                while insert_at < len(lines):
                    cur = lines[insert_at].strip()
                    if cur.startswith(".annotation "):
                        in_ann = True
                    elif in_ann:
                        if cur.startswith(".end annotation"):
                            in_ann = False
                    elif cur.startswith(".param ") or cur.startswith(".end param") or cur.startswith(".prologue") or cur == "":
                        pass
                    else:
                        break
                    insert_at += 1

                shield = [
                    "    const-string v0, \"com.google.android.gms\"",
                    "    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_xiaomios_gms_shield",
                    "    const/16 v0, 0x40",
                    "    iput v0, p0, Lcom/miui/server/greeze/AurogonFilterManager;->mContinueReason:I",
                    "    const/4 v0, 0x0",
                    "    return v0",
                    "    :cond_xiaomios_gms_shield",
                ]
                for offset, s_line in enumerate(shield):
                    lines.insert(insert_at + offset, s_line)
                changed += 1
                break
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def patch_miui_services(decompile_dir: Path, mode: str = "fcm_surgical") -> int:
    total = 0
    print(f"[INFO] [CNNotificationFix] Patching miui-services.jar (mode={mode})...")

    # 1. Surgical Greeze & Aurogon GMS protection (Vector 2/3/9 from biplobsd/fcm_notification_fix)
    greeze = find_smali_file(decompile_dir, "com/miui/server/greeze/GreezeManagerService.smali")
    if greeze:
        n1 = force_method_return_void(greeze, "triggerGMSLimitAction")
        n2 = force_method_return_const(greeze, "isGmsApp", 0)
        if n1:
            print(f"[INFO]   ✓ GreezeManagerService.triggerGMSLimitAction neutralized ({n1})")
            total += n1
        if n2:
            print(f"[INFO]   ✓ GreezeManagerService.isGmsApp forced false for screen-off thaw ({n2})")
            total += n2

    aurogon = find_smali_file(decompile_dir, "com/miui/server/greeze/AurogonFilterManager.smali")
    if aurogon:
        n = _inject_aurogon_gms_shield(aurogon)
        if n:
            print("[INFO]   ✓ AurogonFilterManager.filter: injected GMS CANNOT_FREEZE shield")
            total += n

    # 2. HyperOS 4 (A17) DomesticPolicyManager CN_DEFER_BROADCAST & PolicyMaker ConfigManager.isGlobal
    domestic = find_smali_file(decompile_dir, "com/miui/server/greeze/DomesticPolicyManager.smali")
    if domestic:
        n = _patch_domestic_defer_broadcast(domestic)
        if n:
            print(f"[INFO]   ✓ DomesticPolicyManager.CN_DEFER_BROADCAST bypassed ({n})")
            total += n

    policy_maker = find_smali_file(decompile_dir, "com/miui/server/greeze/power/PolicyMaker.smali")
    if policy_maker:
        n = _force_field_sget_const(policy_maker, "Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z", 1)
        if n:
            print(f"[INFO]   ✓ PolicyMaker: ConfigManager.isGlobal forced true ({n})")
            total += n

    # 3. International-build gates (BroadcastQueue, Alarm, Notification, AMS, AppOps, Doze, WakePath, ProcessSceneCleaner)
    for rel in CN_GATE_CLASSES:
        f = find_smali_file(decompile_dir, rel)
        if f:
            n = replace_is_international_build_checks(f)
            if n:
                print(f"[INFO]   ✓ {f.name}: {n} international-build check(s) patched")
                total += n

    # 4. PolicyManager.CN_MODEL / PolicyManagerConfig.sCnModel:
    #    preserved in fcm_surgical mode (saves battery), disabled register-agnostically in standard mode
    policy = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManager.smali")
    policy_cfg = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManagerConfig.smali")
    if mode == "standard":
        if policy:
            n = _force_field_sput_false(policy, "Lcom/miui/server/greeze/PolicyManager;->CN_MODEL:Z")
            if n:
                print(f"[INFO]   ✓ PolicyManager.smali: CN_MODEL forced false ({n})")
                total += n
        if policy_cfg:
            n = _force_field_sget_const(policy_cfg, "Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z", 0)
            n += _force_field_sput_false(policy_cfg, "Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z")
            if n:
                print(f"[INFO]   ✓ PolicyManagerConfig.smali: sCnModel forced false ({n})")
                total += n
    elif policy or policy_cfg:
        print("[INFO]   • PolicyManager.CN_MODEL / PolicyManagerConfig.sCnModel preserved (fcm_surgical mode keeps kernel freezer for battery life)")

    print(f"[INFO] [CNNotificationFix] Complete ({total} edits)")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ CN Notification & FCM Fix")
    parser.add_argument("--dir", required=True, type=Path)
    parser.add_argument("--mode", choices=["fcm_surgical", "standard"], default="fcm_surgical")
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    patch_miui_services(args.dir, mode=args.mode)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
