#!/usr/bin/env python3
"""Unit tests for XiaomiOS_FrameworkPatcher adaptive MIUI/HyperOS A12-A17+ patchers."""

from __future__ import annotations

import subprocess
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts" / "patches"))

import add_gboard
import cn_notification_fix
import disable_secure_flag
import invoke_custom_a15
import signature_bypass


class TestXiaomiOSPatchers(unittest.TestCase):
    def test_signature_bypass_framework_register_agnostic_and_idempotent(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            # ApkSignatureVerifier
            ver_file = root / "smali" / "android" / "util" / "apk" / "ApkSignatureVerifier.smali"
            ver_file.parent.mkdir(parents=True)
            ver_file.write_text(
                """.class public Landroid/util/apk/ApkSignatureVerifier;
.method public static getMinimumSignatureSchemeVersionForTargetSdk(I)I
    .locals 1
    const/4 v0, 0x2
    return v0
.end method

.method public static verifySignatures(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;IZ)V
    .locals 2
    invoke-static {p0, p1, p2, p3}, Landroid/util/apk/ApkSignatureVerifier;->verifyV1Signature(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Z)V
    return-void
.end method
""",
                encoding="utf-8",
            )
            # ApkSignatureSchemeV2Verifier with arbitrary registers (v11, v2 -> v13)
            v2_file = root / "smali_classes2" / "android" / "util" / "apk" / "ApkSignatureSchemeV2Verifier.smali"
            v2_file.parent.mkdir(parents=True)
            v2_file.write_text(
                """.class public Landroid/util/apk/ApkSignatureSchemeV2Verifier;
.method private static verify([B[B)Z
    .locals 4
    invoke-static {v11, v2}, Ljava/security/MessageDigest;->isEqual([B[B)Z
    move-result v13
    return v13
.end method
""",
                encoding="utf-8",
            )
            # SigningDetails
            sd_file = root / "smali" / "android" / "content" / "pm" / "SigningDetails.smali"
            sd_file.parent.mkdir(parents=True)
            sd_file.write_text(
                """.class public final Landroid/content/pm/SigningDetails;
.method public checkCapability(Landroid/content/pm/SigningDetails;I)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
.method public hasAncestorOrSelf(Landroid/content/pm/SigningDetails;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )

            n1 = signature_bypass.patch_framework(root, 36)
            self.assertGreaterEqual(n1, 5)
            self.assertIn("const/4 v0, 0x0", ver_file.read_text())
            self.assertIn("const/4 p3, 0x0", ver_file.read_text())
            self.assertIn("const/4 v13, 0x1", v2_file.read_text())
            self.assertIn("const/4 v0, 0x1", sd_file.read_text())

            # Idempotency check: second run makes 0 changes
            n2 = signature_bypass.patch_framework(root, 36)
            self.assertEqual(n2, 0)

    def test_signature_bypass_services_and_miui_services(self):
        with tempfile.TemporaryDirectory() as tmp:
            sv_root = Path(tmp) / "sv"
            pms = sv_root / "smali_classes2" / "com" / "android" / "server" / "pm" / "PackageManagerServiceUtils.smali"
            pms.parent.mkdir(parents=True)
            pms.write_text(
                """.class public Lcom/android/server/pm/PackageManagerServiceUtils;
.method public static checkDowngrade(Lcom/android/server/pm/pkg/AndroidPackage;Landroid/content/pm/PackageInfoLite;)V
    .locals 1
    new-instance v0, Ljava/lang/RuntimeException;
    throw v0
.end method
.method public static verifySignatures(Ljava/lang/Object;)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method
.method public static matchSignaturesCompat(Ljava/lang/Object;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            rpu = sv_root / "smali_classes2" / "com" / "android" / "server" / "pm" / "ReconcilePackageUtils.smali"
            rpu.write_text(
                """.class final Lcom/android/server/pm/ReconcilePackageUtils;
.method static constructor <clinit>()V
    .locals 1
    const/4 v0, 0x0
    sput-boolean v0, Lcom/android/server/pm/ReconcilePackageUtils;->ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS:Z
    return-void
.end method
""",
                encoding="utf-8",
            )
            n = signature_bypass.patch_services(sv_root, 35)
            self.assertEqual(n, 4)
            self.assertIn("return-void", pms.read_text())
            self.assertIn("const/4 v0, 0x1", rpu.read_text())
            self.assertEqual(signature_bypass.patch_services(sv_root, 35), 0)

            ms_root = Path(tmp) / "ms"
            ms_pms = ms_root / "smali" / "com" / "android" / "server" / "pm" / "PackageManagerServiceImpl.smali"
            ms_pms.parent.mkdir(parents=True)
            ms_pms.write_text(
                """.class public Lcom/android/server/pm/PackageManagerServiceImpl;
.method public verifyIsolationViolation(Ljava/lang/String;)V
    .locals 1
    throw p1
.end method
.method public canBeUpdate(Ljava/lang/String;)V
    .locals 1
    throw p1
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(signature_bypass.patch_miui_services(ms_root, 35), 2)
            self.assertEqual(signature_bypass.patch_miui_services(ms_root, 35), 0)

    def test_cn_notification_fix_and_secure_flag_and_gboard(self):
        with tempfile.TemporaryDirectory() as tmp:
            ms_root = Path(tmp) / "ms"
            bq = ms_root / "smali" / "com" / "android" / "server" / "am" / "BroadcastQueueModernStubImpl.smali"
            bq.parent.mkdir(parents=True)
            bq.write_text(
                """.class public Lcom/android/server/am/BroadcastQueueModernStubImpl;
.method public isAllowed()Z
    .locals 2
    sget-boolean v5, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    return v5
.end method
""",
                encoding="utf-8",
            )
            greeze = ms_root / "smali" / "com" / "miui" / "server" / "greeze" / "GreezeManagerService.smali"
            greeze.parent.mkdir(parents=True)
            greeze.write_text(
                """.class public Lcom/miui/server/greeze/GreezeManagerService;
.method public triggerGMSLimitAction()V
    .locals 1
    const/4 v0, 0x1
    return-void
.end method
.method public isGmsApp(Ljava/lang/String;)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method
""",
                encoding="utf-8",
            )
            aurogon = ms_root / "smali" / "com" / "miui" / "server" / "greeze" / "AurogonFilterManager.smali"
            aurogon.write_text(
                """.class public Lcom/miui/server/greeze/AurogonFilterManager;
.method public filter(ILjava/lang/String;I)Z
    .locals 0
    const/4 p1, 0x1
    return p1
.end method
""",
                encoding="utf-8",
            )
            pm = ms_root / "smali" / "com" / "miui" / "server" / "greeze" / "PolicyManager.smali"
            pm.write_text(
                """.class public Lcom/miui/server/greeze/PolicyManager;
.method static constructor <clinit>()V
    .locals 1
    const/4 v0, 0x1
    sput-boolean v0, Lcom/miui/server/greeze/PolicyManager;->CN_MODEL:Z
    return-void
.end method
""",
                encoding="utf-8",
            )

            # 1) fcm_surgical mode (default): patches Greeze + Aurogon + IS_INTERNATIONAL_BUILD, preserves CN_MODEL
            n_surg = cn_notification_fix.patch_miui_services(ms_root, mode="fcm_surgical")
            self.assertEqual(n_surg, 4)
            self.assertIn("const/4 v5, 0x1", bq.read_text())
            self.assertNotIn("const/4 v0, 0x1", greeze.read_text())
            self.assertIn("const/4 v0, 0x0", greeze.read_text())
            aurogon_text = aurogon.read_text()
            self.assertIn(".locals 1", aurogon_text)
            self.assertIn("cond_xiaomios_gms_shield", aurogon_text)
            self.assertIn("mContinueReason:I", aurogon_text)
            self.assertNotIn("const/4 v0, 0x0", pm.read_text())

            # Idempotency check in fcm_surgical mode
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_root, mode="fcm_surgical"), 0)

            # 2) standard mode: additionally forces PolicyManager.CN_MODEL = false
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_root, mode="standard"), 1)
            self.assertIn("const/4 v0, 0x0", pm.read_text())
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_root, mode="standard"), 0)

            # Secure flag
            wmsi = ms_root / "smali" / "com" / "android" / "server" / "wm" / "WindowManagerServiceImpl.smali"
            wmsi.parent.mkdir(parents=True)
            wmsi.write_text(
                """.class public Lcom/android/server/wm/WindowManagerServiceImpl;
.method public notAllowCaptureDisplay(Lcom/android/server/wm/RootWindowContainer;I)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(disable_secure_flag.patch_miui_services(ms_root), 1)
            self.assertIn("const/4 v0, 0x0", wmsi.read_text())

            # Gboard
            ime = ms_root / "smali" / "com" / "android" / "server" / "inputmethod" / "InputMethodManagerServiceImpl.smali"
            ime.parent.mkdir(parents=True)
            ime.write_text('const-string v0, "com.baidu.input_mi"\n', encoding="utf-8")
            self.assertEqual(add_gboard.patch_targets(ms_root, add_gboard.MIUI_SERVICES_TARGETS), 1)
            self.assertIn("com.google.android.inputmethod.latin", ime.read_text())

    def test_invoke_custom_a15(self):
        with tempfile.TemporaryDirectory() as tmp:
            f = Path(tmp) / "smali" / "com" / "example" / "MyRecord.smali"
            f.parent.mkdir(parents=True)
            f.write_text(
                """.class final Lcom/example/MyRecord;
.method public final equals(Ljava/lang/Object;)Z
    .locals 1
    invoke-custom {p0, p1}, call_site_0("equals")
    move-result v0
    return v0
.end method
.method public final toString()Ljava/lang/String;
    .locals 1
    invoke-custom {p0}, call_site_1("toString")
    move-result-object v0
    return-object v0
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(invoke_custom_a15.sanitize_invoke_custom(Path(tmp)), 2)
            self.assertNotIn("invoke-custom", f.read_text())

    def test_preserve_stock_mime_types(self):
        with tempfile.TemporaryDirectory() as tmp:
            orig = Path(tmp) / "orig.jar"
            patched = Path(tmp) / "patched.jar"
            with zipfile.ZipFile(orig, "w") as zf:
                zf.writestr("classes.dex", b"dex035")
                zf.writestr("res/debian.mime.types", b"text/plain txt\n")
            with zipfile.ZipFile(patched, "w") as zf:
                zf.writestr("classes.dex", b"dex035patched")
                zf.writestr("res/debian.mime.types", b"CORRUPTED")

            cmd = f'source "{ROOT}/scripts/core/jar_ops.sh" && preserve_stock_mime_types "{orig}" "{patched}"'
            res = subprocess.run(["bash", "-c", cmd], capture_output=True, text=True, check=True)
            self.assertIn("Restored 1 stock res/*.mime.types", res.stdout)
            with zipfile.ZipFile(patched, "r") as zf:
                self.assertEqual(zf.read("res/debian.mime.types"), b"text/plain txt\n")


if __name__ == "__main__":
    unittest.main()
