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
import allow_all_rotations
import auto_brightness_min
import cn_notification_fix
import disable_secure_flag
import extended_power_menu
import fix_theme_reset
import invoke_custom_a15
import kaorios_109
import settings_helper
import signature_bypass
import systemui_plugin_mod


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

    def test_kaorios_109_all_hooks_relocation_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            fw_root = Path(tmp) / "fw"
            (fw_root / "smali_classes3").mkdir(parents=True)

            # 1. ApplicationPackageManager in smali/ (should relocate to smali_classes3/)
            apm = fw_root / "smali" / "android" / "app" / "ApplicationPackageManager.smali"
            apm.parent.mkdir(parents=True)
            apm.write_text(
                """.class public Landroid/app/ApplicationPackageManager;
.method public hasSystemFeature(Ljava/lang/String;I)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            apm_inner = fw_root / "smali" / "android" / "app" / "ApplicationPackageManager$1.smali"
            apm_inner.write_text(".class Landroid/app/ApplicationPackageManager$1;\n", encoding="utf-8")

            # 2. Instrumentation (both newApplication overloads)
            inst = fw_root / "smali" / "android" / "app" / "Instrumentation.smali"
            inst.write_text(
                """.class public Landroid/app/Instrumentation;
.method public static newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
.method public newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
""",
                encoding="utf-8",
            )

            # 3. KeyStore2 with non-v0 return register (v4) to test register-agnosticism
            ks2 = fw_root / "smali_classes2" / "android" / "security" / "KeyStore2.smali"
            ks2.parent.mkdir(parents=True)
            ks2.write_text(
                """.class public Landroid/security/KeyStore2;
.method public getKeyEntry(Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;
    .locals 5
    const/4 v4, 0x0
    return-object v4
.end method
""",
                encoding="utf-8",
            )

            # 4. AndroidKeyStoreSpi with arbitrary registers (v6, v7, v8)
            spi = fw_root / "smali_classes2" / "android" / "security" / "keystore2" / "AndroidKeyStoreSpi.smali"
            spi.parent.mkdir(parents=True)
            spi.write_text(
                """.class public Landroid/security/keystore2/AndroidKeyStoreSpi;
.method public engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;
    .locals 9
    const/4 v8, 0x0
    aput-object v6, v7, v8
    return-object v7
.end method
""",
                encoding="utf-8",
            )

            utils_dir = ROOT / "kaorios_toolbox" / "utils" / "kaorios"
            edits = kaorios_109.patch_framework(fw_root, utils_dir)
            # 1 (APM) + 2 (Instrumentation overloads) + 1 (KeyStore2) + 2 (AndroidKeyStoreSpi) = 6
            self.assertEqual(edits, 6)

            # Utility classes injected into highest smali_classesN (smali_classes3)
            self.assertTrue((fw_root / "smali_classes3" / "com" / "android" / "internal" / "util" / "kaorios" / "KaoriPropsUtils.smali").is_file())

            # ApplicationPackageManager & inner class relocated to smali_classes3
            relocated_apm = fw_root / "smali_classes3" / "android" / "app" / "ApplicationPackageManager.smali"
            self.assertTrue(relocated_apm.is_file())
            self.assertTrue((fw_root / "smali_classes3" / "android" / "app" / "ApplicationPackageManager$1.smali").is_file())
            self.assertFalse(apm.exists())
            apm_text = relocated_apm.read_text()
            self.assertIn(".locals 2", apm_text)
            self.assertIn("KaoriFeatureOverrides;->getOverride", apm_text)

            # Instrumentation both overloads patched with p1 and p3
            inst_text = inst.read_text()
            self.assertIn("invoke-static {p1}, Lcom/android/internal/util/kaorios/KaoriPropsUtils;->KaoriProps(Landroid/content/Context;)V", inst_text)
            self.assertIn("invoke-static {p3}, Lcom/android/internal/util/kaorios/KaoriPropsUtils;->KaoriProps(Landroid/content/Context;)V", inst_text)

            # KeyStore2 register-agnostic v4
            ks2_text = ks2.read_text()
            self.assertIn("invoke-static {v4}, Lcom/android/internal/util/kaorios/KaoriKeyboxHooks;->KaoriGetKeyEntry", ks2_text)
            self.assertIn("move-result-object v4", ks2_text)

            # AndroidKeyStoreSpi both hooks with v7
            spi_text = spi.read_text()
            self.assertIn("KaoriPropsUtils;->KaoriGetCertificateChain()V", spi_text)
            self.assertIn("invoke-static {v7}, Lcom/android/internal/util/kaorios/KaoriKeyboxHooks;->KaoriGetCertificateChain", spi_text)
            self.assertIn("move-result-object v7", spi_text)

            # Idempotency check
            self.assertEqual(kaorios_109.patch_framework(fw_root, utils_dir), 0)

    def test_fix_theme_reset_all_layers_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            # 1. miui-services: ActivityManagerServiceImpl calling DrmBroadcast with non-v4 registers
            ms_root = Path(tmp) / "ms"
            ams = ms_root / "smali" / "com" / "android" / "server" / "am" / "ActivityManagerServiceImpl.smali"
            ams.parent.mkdir(parents=True)
            ams.write_text(
                """.class public Lcom/android/server/am/ActivityManagerServiceImpl;
.method public systemReady()V
    .locals 12
    iget-object v11, p0, Lcom/android/server/am/ActivityManagerServiceImpl;->mContext:Landroid/content/Context;
    invoke-static {v11}, Lmiui/drm/DrmBroadcast;->getInstance(Landroid/content/Context;)Lmiui/drm/DrmBroadcast;
    move-result-object v9
    invoke-virtual {v9}, Lmiui/drm/DrmBroadcast;->broadcast()V
    return-void
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(fix_theme_reset.patch_miui_services(ms_root), 1)
            ams_text = ams.read_text()
            self.assertNotIn("DrmBroadcast;->getInstance", ams_text)
            self.assertNotIn("DrmBroadcast;->broadcast()V", ams_text)
            self.assertIn("mContext:Landroid/content/Context;", ams_text)
            self.assertEqual(fix_theme_reset.patch_miui_services(ms_root), 0)

            # 2. miui-framework: DrmBroadcast, ThemeReceiver, ValidateThemeTask, DrmManager
            mf_root = Path(tmp) / "mf"
            drm_dir = mf_root / "smali" / "miui" / "drm"
            drm_dir.mkdir(parents=True)

            drm_bcast = drm_dir / "DrmBroadcast.smali"
            drm_bcast.write_text(
                """.class public Lmiui/drm/DrmBroadcast;
.method public broadcast()V
    .locals 1
    const/4 v0, 0x1
    return-void
.end method
""",
                encoding="utf-8",
            )
            receiver = drm_dir / "ThemeReceiver.smali"
            receiver.write_text(
                """.class public Lmiui/drm/ThemeReceiver;
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    const/4 v0, 0x1
    return-void
.end method
.method private validateTheme(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            vtask = drm_dir / "ThemeReceiver$ValidateThemeTask.smali"
            vtask.write_text(
                """.class Lmiui/drm/ThemeReceiver$ValidateThemeTask;
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    const/4 v0, 0x0
    return-object v0
.end method
""",
                encoding="utf-8",
            )
            drm_mgr = drm_dir / "DrmManager.smali"
            drm_mgr.write_text(
                """.class public Lmiui/drm/DrmManager;
.method public static isLegal(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)Lmiui/drm/DrmManager$DrmResult;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
.method public static isLegal(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Lmiui/drm/DrmManager$DrmResult;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
.method public static isPermanentRights(Ljava/io/File;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )

            # 1 (DrmBroadcast) + 2 (ThemeReceiver) + 1 (ValidateThemeTask) + 2 (isLegal) + 1 (isPermanentRights) = 7
            self.assertEqual(fix_theme_reset.patch_miui_framework(mf_root), 7)
            self.assertIn(".locals 0\n\n    return-void", drm_bcast.read_text())
            self.assertIn("const/4 v0, 0x1", receiver.read_text())
            self.assertNotIn("toString()", vtask.read_text())
            self.assertEqual(drm_mgr.read_text().count("DRM_SUCCESS:Lmiui/drm/DrmManager$DrmResult;"), 2)
            self.assertIn("const/4 v0, 0x1", drm_mgr.read_text())
            # Idempotency check
            self.assertEqual(fix_theme_reset.patch_miui_framework(mf_root), 0)

    def test_enhanced_keyboard_unlock(self):
        with tempfile.TemporaryDirectory() as tmp:
            mf_root = Path(tmp) / "mf"
            ime = mf_root / "smali" / "android" / "inputmethodservice" / "InputMethodServiceInjector.smali"
            ime.parent.mkdir(parents=True)
            ime.write_text(
                """.class public Landroid/inputmethodservice/InputMethodServiceInjector;
.field private static sIsImeSupport:I
.method public static isImeSupport(Landroid/content/Context;)Z
    .locals 1
    const-string v0, "com.baidu.input_mi"
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            edits = add_gboard.patch_targets(mf_root, add_gboard.MIUI_FRAMEWORK_TARGETS, unlock_enhanced_ime=True)
            self.assertEqual(edits, 2)
            text = ime.read_text()
            self.assertIn("sput v0, Landroid/inputmethodservice/InputMethodServiceInjector;->sIsImeSupport:I", text)
            self.assertIn("const/4 v0, 0x1", text)
            # Idempotency
            self.assertEqual(
                add_gboard.patch_targets(mf_root, add_gboard.MIUI_FRAMEWORK_TARGETS, unlock_enhanced_ime=True), 0
            )

    def test_extended_power_menu_framework_and_services_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            # 1. framework.jar IStatusBarService AIDL files (using arbitrary registers)
            fw_root = Path(tmp) / "fw"
            sb_dir = fw_root / "smali_classes2" / "com" / "android" / "internal" / "statusbar"
            sb_dir.mkdir(parents=True)
            (sb_dir / "IStatusBarService.smali").write_text(
                ".class public interface abstract Lcom/android/internal/statusbar/IStatusBarService;\n"
                ".method public abstract reboot(Z)V\n.end method\n",
                encoding="utf-8",
            )
            (sb_dir / "IStatusBarService$Default.smali").write_text(
                ".class public Lcom/android/internal/statusbar/IStatusBarService$Default;\n"
                ".method public reboot(Z)V\n    .locals 0\n    return-void\n.end method\n",
                encoding="utf-8",
            )
            (sb_dir / "IStatusBarService$Stub.smali").write_text(
                """.class public abstract Lcom/android/internal/statusbar/IStatusBarService$Stub;
.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 10
    invoke-virtual {v9}, Landroid/os/Parcel;->readBoolean()Z
    move-result v4
    invoke-virtual {v5, v4}, Lcom/android/internal/statusbar/IStatusBarService$Stub;->reboot(Z)V
    return v4
.end method
""",
                encoding="utf-8",
            )
            (sb_dir / "IStatusBarService$Stub$Proxy.smali").write_text(
                """.class Lcom/android/internal/statusbar/IStatusBarService$Stub$Proxy;
.method public reboot(Z)V
    .locals 2
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeBoolean(Z)V
    return-void
.end method
""",
                encoding="utf-8",
            )

            self.assertEqual(extended_power_menu.patch_framework(fw_root), 4)
            self.assertIn("reboot(I)V", (sb_dir / "IStatusBarService.smali").read_text())
            self.assertIn("reboot(I)V", (sb_dir / "IStatusBarService$Default.smali").read_text())
            stub_txt = (sb_dir / "IStatusBarService$Stub.smali").read_text()
            self.assertIn("Parcel;->readInt()I", stub_txt)
            self.assertIn("->reboot(I)V", stub_txt)
            proxy_txt = (sb_dir / "IStatusBarService$Stub$Proxy.smali").read_text()
            self.assertIn("reboot(I)V", proxy_txt)
            self.assertIn("Parcel;->writeInt(I)V", proxy_txt)
            # Idempotency
            self.assertEqual(extended_power_menu.patch_framework(fw_root), 0)

            # 2. services.jar StatusBarManagerService surgical in-place patch
            sv_root = Path(tmp) / "sv"
            sv_dir = sv_root / "smali_classes3" / "com" / "android" / "server" / "statusbar"
            sv_dir.mkdir(parents=True)
            sbms = sv_dir / "StatusBarManagerService.smali"
            sbms.write_text(
                """.class public Lcom/android/server/statusbar/StatusBarManagerService;
.method private static final getUiContext()Landroid/content/Context;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
.method public reboot(Z)V
    .locals 2
    invoke-direct {p0}, Lcom/android/server/statusbar/StatusBarManagerService;->enforceStatusBarService()V
    invoke-direct {p0}, Lcom/android/server/statusbar/StatusBarManagerService;->enforceValidCallingUser()V
    invoke-static {v0, v1}, Lcom/android/server/power/ShutdownCheckPoints;->recordCheckPoint(ILjava/lang/String;)V
    invoke-interface {v0}, Lcom/android/server/notification/NotificationDelegate;->prepareForPossibleShutdown()V
    return-void
.end method
""",
                encoding="utf-8",
            )

            self.assertEqual(extended_power_menu.patch_services(sv_root), 3)
            sbms_txt = sbms.read_text()
            self.assertIn(".method public reboot(I)V", sbms_txt)
            self.assertIn('"recovery"', sbms_txt)
            self.assertIn('"bootloader"', sbms_txt)
            self.assertIn('"safemode"', sbms_txt)
            self.assertIn("StatusBarManagerService$XiaomiOSRebootTask;", sbms_txt)
            self.assertIn("xiaomiosRebootRun(Ljava/lang/String;)V", sbms_txt)
            task_file = sv_dir / "StatusBarManagerService$XiaomiOSRebootTask.smali"
            self.assertTrue(task_file.is_file())
            self.assertIn("xiaomiosRebootRun(Ljava/lang/String;)V", task_file.read_text())
            # Idempotency
            self.assertEqual(extended_power_menu.patch_services(sv_root), 0)

            # 3. Stock MiuiSystemUI.apk smali patcher (3-Pill Glass UI hooks + reboot(I) sync + 16 smali files)
            ui_root = Path(tmp) / "ui"
            gac = ui_root / "smali_classes2" / "com" / "android" / "systemui" / "globalactions" / "GlobalActionsComponent.smali"
            gac.parent.mkdir(parents=True)
            gac.write_text(
                """.class public final Lcom/android/systemui/globalactions/GlobalActionsComponent;
.method public final handleShowGlobalActionsMenu()V
    .locals 0
    .prologue
    return-void
.end method
.method public final handleShowOrHideGlobalActionsMenu()V
    .registers 1
    return-void
.end method
.method public final reboot(Z)V
    .locals 2
    iget-object p0, p0, Lcom/android/systemui/globalactions/GlobalActionsComponent;->mBarService:Lcom/android/internal/statusbar/IStatusBarService;
    invoke-interface {p0, p1}, Lcom/android/internal/statusbar/IStatusBarService;->reboot(Z)V
    return-void
.end method
""",
                encoding="utf-8",
            )
            lr = ui_root / "smali_classes3" / "com" / "miui" / "systemui" / "globalactions" / "ShutdownInteractor$LocalReceiver.smali"
            lr.parent.mkdir(parents=True)
            lr.write_text(
                """.class public final Lcom/miui/systemui/globalactions/ShutdownInteractor$LocalReceiver;
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    invoke-interface {p2, p0}, Lcom/android/internal/statusbar/IStatusBarService;->reboot(Z)V
    return-void
.end method
""",
                encoding="utf-8",
            )
            # 2 menu hooks + 2 reboot(Z)->reboot(I) files + 16 XiaomiOSPowerMenu*.smali files = 20
            self.assertEqual(extended_power_menu.patch_miui_systemui_smali(ui_root), 20)
            gac_txt = gac.read_text()
            self.assertIn(".locals 1", gac_txt)
            self.assertIn(".registers 2", gac_txt)
            self.assertIn("XiaomiOSPowerMenu;->show(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z", gac_txt)
            self.assertIn("XiaomiOSPowerMenu;->showOrHide(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z", gac_txt)
            self.assertIn("IStatusBarService;->reboot(I)V", gac_txt)
            self.assertNotIn("IStatusBarService;->reboot(Z)V", gac_txt)
            self.assertIn("IStatusBarService;->reboot(I)V", lr.read_text())
            injected_dir = ui_root / "smali_classes4" / "com" / "android" / "systemui" / "globalactions"
            self.assertTrue((injected_dir / "XiaomiOSPowerMenu.smali").is_file())
            self.assertTrue((injected_dir / "XiaomiOSPowerMenu$PillSliderView.smali").is_file())
            self.assertEqual(len(list(injected_dir.glob("XiaomiOSPowerMenu*.smali"))), 16)
            self.assertEqual(extended_power_menu.patch_miui_systemui_smali(ui_root), 0)

    def test_allow_all_rotations_auto_brightness_min_and_settings_helper(self):
        with tempfile.TemporaryDirectory() as tmp:
            # 1. SettingsHelper injection into fresh smali_classes<N+1> + idempotency
            fw_root = Path(tmp) / "fw"
            (fw_root / "smali_classes4").mkdir(parents=True)
            rp = fw_root / "smali" / "com" / "android" / "internal" / "view" / "RotationPolicy.smali"
            rp.parent.mkdir(parents=True)
            rp.write_text(
                """.class public final Lcom/android/internal/view/RotationPolicy;
.method public static areAllRotationsAllowed(Landroid/content/Context;)Z
    .locals 2
    const v1, 0x1110022
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            sh_pack = ROOT / "templates" / "smali-packs" / "SettingsHelper"
            self.assertGreaterEqual(settings_helper.patch_framework(fw_root, sh_pack), 90)
            self.assertTrue((fw_root / "smali_classes5" / "android" / "preference" / "SettingsHelper.smali").is_file())
            self.assertEqual(settings_helper.patch_framework(fw_root, sh_pack), 0)

            # 2. Allow All Rotations (framework + services) preserving ROM's own resId 0x1110022
            self.assertEqual(allow_all_rotations.patch_framework(fw_root), 1)
            rp_txt = rp.read_text()
            self.assertIn("0x1110022", rp_txt)
            self.assertIn('"allow_all_rotations"', rp_txt)
            self.assertEqual(allow_all_rotations.patch_framework(fw_root), 0)

            sv_root = Path(tmp) / "sv"
            dr = sv_root / "smali_classes2" / "com" / "android" / "server" / "wm" / "DisplayRotation.smali"
            dr.parent.mkdir(parents=True)
            dr.write_text(
                """.class public Lcom/android/server/wm/DisplayRotation;
.method public resetAllowAllRotations()V
    .locals 0
    return-void
.end method
.method private readAllowAllRotations()V
    .locals 3
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const v1, 0x1110022
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
    iput v0, p0, Lcom/android/server/wm/DisplayRotation;->mAllowAllRotations:I
    return-void
.end method
""",
                encoding="utf-8",
            )
            obs = dr.parent / "DisplayRotation$SettingsObserver.smali"
            obs.write_text(
                """.class Lcom/android/server/wm/DisplayRotation$SettingsObserver;
.method observe()V
    .locals 4
    invoke-virtual {v0, v1, v2, p0, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V
    return-void
.end method
.method public onChange(Z)V
    .locals 0
    return-void
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(allow_all_rotations.patch_services(sv_root), 3)
            self.assertIn("RotationPolicy;->areAllRotationsAllowed(Landroid/content/Context;)Z", dr.read_text())
            self.assertIn('"allow_all_rotations"', obs.read_text())
            self.assertIn("DisplayRotation;->resetAllowAllRotations()V", obs.read_text())
            self.assertEqual(allow_all_rotations.patch_services(sv_root), 0)

            # 3. Auto Brightness Min (API 36)
            abc = sv_root / "smali_classes2" / "com" / "android" / "server" / "display" / "AutomaticBrightnessController.smali"
            abc.parent.mkdir(parents=True)
            abc.write_text(
                """.class Lcom/android/server/display/AutomaticBrightnessController;
.method constructor <init>(Landroid/content/Context;)V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
.method private clampScreenBrightness(F)F
    .locals 3
    iget-object v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;
    invoke-virtual {v1}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMin()F
    move-result v1
    return v1
.end method
""",
                encoding="utf-8",
            )
            abm_pack = ROOT / "templates" / "smali-packs" / "automatic_brightness_min"
            self.assertEqual(auto_brightness_min.patch_services(sv_root, 36, abm_pack), 6)
            self.assertTrue((abc.parent / "AutoBrightnessMinRangeController.smali").is_file())
            abc_txt = abc.read_text()
            self.assertIn("invoke-direct/range {p0 .. p0}, Lcom/android/server/display/AutomaticBrightnessController;->createMinRangeController()V", abc_txt)
            self.assertIn("iget v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F", abc_txt)
            self.assertEqual(auto_brightness_min.patch_services(sv_root, 36, abm_pack), 0)

    def test_systemui_plugin_mod_header_bar_and_full_mod_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            # Prepare synthetic decompiled MiuiSystemUIPlugin tree
            def make_plugin_tree(root: Path) -> None:
                (root / "res" / "layout").mkdir(parents=True)
                (root / "res" / "drawable").mkdir(parents=True)
                (root / "res" / "values").mkdir(parents=True)
                (root / "res" / "values-vi").mkdir(parents=True)
                (root / "res" / "values-zh-rCN").mkdir(parents=True)
                (root / "res" / "layout" / "device_controls_entry.xml").write_text("<LinearLayout/>\n", encoding="utf-8")
                (root / "res" / "drawable" / "ic_reboot.xml").write_text("<vector/>\n", encoding="utf-8")
                (root / "res" / "drawable" / "ic_shutdown.xml").write_text("<vector/>\n", encoding="utf-8")
                (root / "res" / "values" / "colors.xml").write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n', encoding="utf-8")
                (root / "res" / "values" / "strings.xml").write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n', encoding="utf-8")
                (root / "res" / "values-vi" / "strings.xml").write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n', encoding="utf-8")
                (root / "res" / "values-zh-rCN" / "strings.xml").write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n', encoding="utf-8")
                (root / "res" / "values" / "dimens.xml").write_text(
                    '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <dimen name="slider_margin_end">160.0dip</dimen>\n</resources>\n',
                    encoding="utf-8",
                )
                (root / "res" / "values" / "public.xml").write_text(
                    '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
                    '    <public type="color" name="reboot_color" id="0x7f060644" />\n'
                    '    <public type="drawable" name="ic_reboot" id="0x7f080a00" />\n'
                    '    <public type="string" name="restart" id="0x7f110300" />\n'
                    '</resources>\n',
                    encoding="utf-8",
                )
                ga_dir = root / "smali_classes2" / "com" / "android" / "systemui" / "miui" / "globalactions"
                ga_dir.mkdir(parents=True)
                (ga_dir / "MiuiGlobalActionsDialog.smali").write_text(".class Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;\n", encoding="utf-8")
                (ga_dir / "R$drawable.smali").write_text(".class public final Lcom/android/systemui/miui/globalactions/R$drawable;\n# direct methods\n", encoding="utf-8")
                (ga_dir / "R$string.smali").write_text(".class public final Lcom/android/systemui/miui/globalactions/R$string;\n# direct methods\n", encoding="utf-8")
                (ga_dir / "R$color.smali").write_text(".class public final Lcom/android/systemui/miui/globalactions/R$color;\n# direct methods\n", encoding="utf-8")

            # 1. header_bar mode
            hb = Path(tmp) / "hb"
            make_plugin_tree(hb)
            edits_hb = systemui_plugin_mod.patch_decompiled_plugin(hb, mode="header_bar")
            self.assertGreater(edits_hb, 60)
            self.assertIn("htos.widget.PowerMenu", (hb / "res/layout/device_controls_entry.xml").read_text())
            self.assertTrue((hb / "res/drawable/ic_cc_settings.xml").is_file())
            self.assertTrue((hb / "assets/weather/weather_icon_0_day.png").is_file())
            self.assertTrue((hb / "smali_classes3/htos/widget/PowerMenu.smali").is_file())
            self.assertIn("Process;->killProcess(I)V", (hb / "smali_classes3/htos/widget/NAImageViewOnClickAppClass.smali").read_text())
            self.assertIn('name="ic_cc_settings" id="0x7f080a01"', (hb / "res/values/public.xml").read_text())
            # Must NOT touch slider_margin_end or add full_mod drawables
            self.assertIn("160.0dip", (hb / "res/values/dimens.xml").read_text())
            self.assertFalse((hb / "res/drawable/ic_bootloader.xml").exists())
            # Idempotency
            self.assertEqual(systemui_plugin_mod.patch_decompiled_plugin(hb, mode="header_bar"), 0)

            # 2. full_mod mode
            fm = Path(tmp) / "fm"
            make_plugin_tree(fm)
            edits_fm = systemui_plugin_mod.patch_decompiled_plugin(fm, mode="full_mod")
            self.assertGreater(edits_fm, edits_hb)
            self.assertIn("40.0dip", (fm / "res/values/dimens.xml").read_text())
            self.assertIn("Máy bay", (fm / "res/values-vi/strings.xml").read_text())
            self.assertIn("bootloader_color", (fm / "res/values/colors.xml").read_text())
            self.assertTrue((fm / "res/drawable/ic_bootloader.xml").is_file())
            # Dynamic public.xml ID must exactly match synced R$drawable.smali
            pub_txt = (fm / "res/values/public.xml").read_text()
            r_drw_txt = (fm / "smali_classes2/com/android/systemui/miui/globalactions/R$drawable.smali").read_text()
            self.assertIn('name="ic_bootloader" id="0x7f080a04"', pub_txt)
            self.assertIn(".field public static final ic_bootloader:I = 0x7f080a04", r_drw_txt)
            util_txt = (fm / "smali_classes2/com/android/systemui/miui/globalactions/Util.smali").read_text()
            self.assertIn("IStatusBarService;->reboot(I)V", util_txt)
            self.assertIn("Settings$System;->getInt(", util_txt)
            # Idempotency
            self.assertEqual(systemui_plugin_mod.patch_decompiled_plugin(fm, mode="full_mod"), 0)


if __name__ == "__main__":
    unittest.main()
