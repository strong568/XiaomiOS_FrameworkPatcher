#!/usr/bin/env python3
"""Universal Extended Power Menu patcher for MIUI / HyperOS Android 12-17+.

Surgically converts IStatusBarService.reboot(Z)V -> reboot(I)V in framework.jar and
StatusBarManagerService.reboot(Z)V -> reboot(I)V in services.jar WITHOUT overwriting
the whole StatusBarManagerService.smali file, making it safe across all A12-A17+ builds.

Reboot mode integer mapping (Xiaomi.eu / HyperHT / modded MiuiSystemUI convention):
  0 (default) -> "userrequested" (normal reboot)
  1           -> "safemode"      (ShutdownThread.rebootSafeMode)
  2           -> "recovery"      (ShutdownThread.reboot(..., "recovery", false))
  3           -> "bootloader"    (ShutdownThread.reboot(..., "bootloader", false))

NOTE: Requires a modded MiuiSystemUI.apk that calls IStatusBarService.reboot(int).
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from smali_utils import _iter_method_spans, find_smali_file

REBOOT_TASK_CLASS = "Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;"
REBOOT_TASK_SMALI = """.class final Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mReason:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;->mReason:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;->mReason:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/statusbar/StatusBarManagerService;->xiaomiosRebootRun(Ljava/lang/String;)V

    return-void
.end method
"""


def _patch_method_sig_reboot(file_path: Path) -> int:
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    new_text, count = re.subn(r"(?m)^(\.method[^\n]*\breboot)\(Z\)V\b", r"\1(I)V", text)
    if count:
        file_path.write_text(new_text, encoding="utf-8")
    return count


def _patch_stub(file_path: Path) -> int:
    """Register-agnostically convert Parcel.readBoolean()Z -> readInt()I + reboot(Z)V -> reboot(I)V in IStatusBarService$Stub."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    for i, line in enumerate(lines):
        if "Lcom/android/internal/statusbar/IStatusBarService$Stub;->reboot(Z)V" in line or (
            "->reboot(Z)V" in line and "IStatusBarService" in line
        ):
            # Look backward up to 12 lines for Parcel;->readBoolean()Z
            for j in range(i - 1, max(-1, i - 13), -1):
                if "Landroid/os/Parcel;->readBoolean()Z" in lines[j]:
                    lines[j] = lines[j].replace("Landroid/os/Parcel;->readBoolean()Z", "Landroid/os/Parcel;->readInt()I")
                    break
            lines[i] = lines[i].replace("->reboot(Z)V", "->reboot(I)V")
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_proxy(file_path: Path) -> int:
    """Register-agnostically convert reboot(Z)V -> reboot(I)V and writeBoolean(Z)V -> writeInt(I)V in Proxy."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    in_reboot = False
    for i, line in enumerate(lines):
        st = line.strip()
        if st.startswith(".method ") and " reboot(Z)V" in st:
            lines[i] = line.replace("reboot(Z)V", "reboot(I)V")
            in_reboot = True
            changed += 1
        elif in_reboot:
            if "Landroid/os/Parcel;->writeBoolean(Z)V" in line:
                lines[i] = line.replace("Landroid/os/Parcel;->writeBoolean(Z)V", "Landroid/os/Parcel;->writeInt(I)V")
            elif st.startswith(".end method"):
                in_reboot = False

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def patch_framework(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [ExtendedPowerMenu] Patching framework.jar (IStatusBarService AIDL)...")

    for rel in (
        "com/android/internal/statusbar/IStatusBarService.smali",
        "com/android/internal/statusbar/IStatusBarService$Default.smali",
    ):
        f = find_smali_file(decompile_dir, rel)
        if f:
            n = _patch_method_sig_reboot(f)
            if n:
                print(f"[INFO]   ✓ {f.name}: reboot(Z)V -> reboot(I)V")
                total += n

    stub = find_smali_file(decompile_dir, "com/android/internal/statusbar/IStatusBarService$Stub.smali")
    if stub:
        n = _patch_stub(stub)
        if n:
            print(f"[INFO]   ✓ {stub.name}: readBoolean/reboot(Z)V -> readInt/reboot(I)V")
            total += n

    proxy = find_smali_file(decompile_dir, "com/android/internal/statusbar/IStatusBarService$Stub$Proxy.smali")
    if proxy:
        n = _patch_proxy(proxy)
        if n:
            print(f"[INFO]   ✓ {proxy.name}: writeBoolean/reboot(Z)V -> writeInt/reboot(I)V")
            total += n

    print(f"[INFO] [ExtendedPowerMenu] framework.jar complete ({total} edit(s))")
    return total


def patch_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [ExtendedPowerMenu] Patching services.jar (StatusBarManagerService)...")

    sbms = find_smali_file(decompile_dir, "com/android/server/statusbar/StatusBarManagerService.smali")
    if not sbms:
        print("[WARN] [ExtendedPowerMenu] StatusBarManagerService.smali not found")
        return 0

    text = sbms.read_text(encoding="utf-8", errors="ignore")
    lines = text.splitlines()

    # Check if already patched
    has_reboot_int = any(re.match(r"^\.method\s+.*\breboot\(I\)V\s*$", ln.strip()) for ln in lines)
    has_helper = "xiaomiosRebootRun(Ljava/lang/String;)V" in text

    # Feature-detect methods present in this ROM's StatusBarManagerService for A12-A17 compatibility
    has_enforce_valid_user = "->enforceValidCallingUser()V" in text
    has_shutdown_checkpoints = "ShutdownCheckPoints;->recordCheckPoint(ILjava/lang/String;)V" in text
    has_prepare_shutdown = "->prepareForPossibleShutdown()V" in text
    has_get_ui_context = "->getUiContext()Landroid/content/Context;" in text

    if not has_reboot_int:
        spans = [
            (s, e, h)
            for s, e, h in _iter_method_spans(lines)
            if " reboot(Z)V" in h
        ]
        if not spans:
            print("[WARN] [ExtendedPowerMenu] StatusBarManagerService.reboot(Z)V not found")
            return 0

        s, e, header = spans[0]
        new_header = header.replace("reboot(Z)V", "reboot(I)V")

        body: list[str] = [
            "    .locals 5",
            "",
            "    invoke-direct {p0}, Lcom/android/server/statusbar/StatusBarManagerService;->enforceStatusBarService()V",
        ]
        if has_enforce_valid_user:
            body.extend([
                "",
                "    invoke-direct {p0}, Lcom/android/server/statusbar/StatusBarManagerService;->enforceValidCallingUser()V",
            ])

        body.extend([
            "",
            "    const/4 v0, 0x1",
            "    if-ne p1, v0, :cond_epm_chk2",
            "    const-string/jumbo v0, \"safemode\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_chk2",
            "    const/4 v0, 0x2",
            "    if-ne p1, v0, :cond_epm_chk3",
            "    const-string/jumbo v0, \"recovery\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_chk3",
            "    const/4 v0, 0x3",
            "    if-ne p1, v0, :cond_epm_default",
            "    const-string v0, \"bootloader\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_default",
            "    const-string/jumbo v0, \"userrequested\"",
            "",
            "    :goto_epm_reason",
        ])

        if has_shutdown_checkpoints:
            body.extend([
                "    invoke-static {}, Landroid/os/Binder;->getCallingPid()I",
                "    move-result v1",
                "    invoke-static {v1, v0}, Lcom/android/server/power/ShutdownCheckPoints;->recordCheckPoint(ILjava/lang/String;)V",
                "",
            ])

        body.extend([
            "    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J",
            "    move-result-wide v1",
            "",
            "    :try_start_epm",
        ])

        if has_prepare_shutdown:
            body.extend([
                "    iget-object v3, p0, Lcom/android/server/statusbar/StatusBarManagerService;->mNotificationDelegate:Lcom/android/server/notification/NotificationDelegate;",
                "    if-eqz v3, :cond_epm_post",
                "    invoke-interface {v3}, Lcom/android/server/notification/NotificationDelegate;->prepareForPossibleShutdown()V",
                "",
                "    :cond_epm_post",
            ])

        body.extend([
            "    iget-object v3, p0, Lcom/android/server/statusbar/StatusBarManagerService;->mHandler:Landroid/os/Handler;",
            f"    new-instance v4, {REBOOT_TASK_CLASS}",
            f"    invoke-direct {{v4, v0}}, {REBOOT_TASK_CLASS}-><init>(Ljava/lang/String;)V",
            "    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z",
            "    :try_end_epm",
            "    .catchall {:try_start_epm .. :try_end_epm} :catchall_epm",
            "",
            "    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V",
            "    return-void",
            "",
            "    :catchall_epm",
            "    move-exception v3",
            "    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V",
            "    throw v3",
        ])

        lines[s] = new_header
        lines[s + 1 : e] = body
        total += 1
        print("[INFO]   ✓ StatusBarManagerService.reboot(Z)V -> reboot(I)V (0=normal, 1=safemode, 2=recovery, 3=bootloader)")

    if not has_helper:
        if has_get_ui_context:
            ctx_fetch = [
                "    invoke-static {}, Lcom/android/server/statusbar/StatusBarManagerService;->getUiContext()Landroid/content/Context;",
                "    move-result-object v0",
            ]
        else:
            ctx_fetch = [
                "    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;",
                "    move-result-object v0",
                "    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemUiContext()Landroid/app/ContextImpl;",
                "    move-result-object v0",
            ]

        helper_method = [
            "",
            ".method static synthetic xiaomiosRebootRun(Ljava/lang/String;)V",
            "    .locals 2",
            "",
            "    const-string/jumbo v0, \"safemode\"",
            "    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z",
            "    move-result v0",
            "    if-eqz v0, :cond_epm_run_normal",
            "",
            *ctx_fetch,
            "    const/4 v1, 0x1",
            "    invoke-static {v0, v1}, Lcom/android/server/power/ShutdownThread;->rebootSafeMode(Landroid/content/Context;Z)V",
            "    return-void",
            "",
            "    :cond_epm_run_normal",
            *ctx_fetch,
            "    const/4 v1, 0x0",
            "    invoke-static {v0, p0, v1}, Lcom/android/server/power/ShutdownThread;->reboot(Landroid/content/Context;Ljava/lang/String;Z)V",
            "    return-void",
            ".end method",
        ]
        lines.extend(helper_method)
        total += 1

    if total:
        sbms.write_text("\n".join(lines) + "\n", encoding="utf-8")

    task_file = sbms.parent / "StatusBarManagerService$XiaomiOSRebootTask.smali"
    if not task_file.is_file() or task_file.read_text(encoding="utf-8", errors="ignore") != REBOOT_TASK_SMALI:
        task_file.write_text(REBOOT_TASK_SMALI, encoding="utf-8")
        total += 1
        print(f"[INFO]   ✓ Wrote {task_file.name}")

    print(f"[INFO] [ExtendedPowerMenu] services.jar complete ({total} edit(s))")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Extended Power Menu Patcher")
    parser.add_argument("--target", required=True, choices=["framework", "services"])
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "framework":
        patch_framework(args.dir)
    else:
        patch_services(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
