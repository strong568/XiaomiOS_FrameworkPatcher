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
import hyperos4_systemui_mods
import invoke_custom_a15
import kaorios_109
import kaorios_2062
import miui_extras
import patch_vbmeta
import settings_helper
import signature_bypass
import systemui_plugin_mod
import vendor_fstab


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

            # Copy unpatched fixtures first so standard mode is tested cleanly
            import shutil

            ms_std = Path(tmp) / "ms_std"
            shutil.copytree(ms_root, ms_std)

            # 1) fcm_surgical mode (default): injects CnNotifFixHook, gates Greeze + Aurogon + IS_INTERNATIONAL_BUILD, preserves CN_MODEL
            n_surg = cn_notification_fix.patch_miui_services(ms_root, mode="fcm_surgical")
            self.assertGreaterEqual(n_surg, 5)
            self.assertTrue((ms_root / "smali" / "com" / "miui" / "server" / "notiffix" / "CnNotifFixHook.smali").is_file())
            self.assertIn("CnNotifFixHook;->bypassBg()Z", bq.read_text())
            greeze_text = greeze.read_text()
            self.assertIn("CnNotifFixHook;->keepGms()Z", greeze_text)
            self.assertIn(":cond_xiaomios_gms_limit", greeze_text)
            self.assertIn(":cond_xiaomios_is_gms", greeze_text)
            aurogon_text = aurogon.read_text()
            self.assertIn(".locals 1", aurogon_text)
            self.assertIn("cond_xiaomios_gms_shield", aurogon_text)
            self.assertIn("CnNotifFixHook;->keepGms()Z", aurogon_text)
            self.assertIn("mContinueReason:I", aurogon_text)
            self.assertNotIn("const/4 v0, 0x0", pm.read_text())

            # Idempotency check in fcm_surgical mode
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_root, mode="fcm_surgical"), 0)

            # 2) standard mode: static IS_INTERNATIONAL_BUILD=true + PolicyManager.CN_MODEL=false
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_std, mode="standard"), 5)
            std_bq = ms_std / "smali" / "com" / "android" / "server" / "am" / "BroadcastQueueModernStubImpl.smali"
            std_pm = ms_std / "smali" / "com" / "miui" / "server" / "greeze" / "PolicyManager.smali"
            self.assertIn("const/4 v5, 0x1", std_bq.read_text())
            self.assertIn("const/4 v0, 0x0", std_pm.read_text())
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_std, mode="standard"), 0)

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

    def test_systemui_plugin_mod_header_bar_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            def make_plugin_tree(root: Path) -> None:
                (root / "res" / "layout").mkdir(parents=True)
                (root / "res" / "drawable").mkdir(parents=True)
                (root / "res" / "values").mkdir(parents=True)
                (root / "res" / "layout" / "device_controls_entry.xml").write_text("<LinearLayout/>\n", encoding="utf-8")
                (root / "res" / "drawable" / "ic_reboot.xml").write_text("<vector/>\n", encoding="utf-8")
                (root / "res" / "drawable" / "ic_shutdown.xml").write_text("<vector/>\n", encoding="utf-8")
                (root / "res" / "values" / "dimens.xml").write_text(
                    '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <dimen name="slider_margin_end">160.0dip</dimen>\n</resources>\n',
                    encoding="utf-8",
                )
                (root / "res" / "values" / "public.xml").write_text(
                    '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
                    '    <public type="drawable" name="ic_reboot" id="0x7f080a00" />\n'
                    '</resources>\n',
                    encoding="utf-8",
                )
                (root / "smali_classes2").mkdir(parents=True)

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
            self.assertIn(":catchall_1", (hb / "smali_classes3/com/android/systemui/statusbar/WeatherIcons.smali").read_text())
            self.assertIn(":catchall_1", (hb / "smali_classes3/com/android/systemui/statusbar/WeatherView$WeatherRunnable.smali").read_text())
            self.assertIn('name="ic_cc_settings" id="0x7f080a01"', (hb / "res/values/public.xml").read_text())
            self.assertIn("160.0dip", (hb / "res/values/dimens.xml").read_text())
            # Idempotency
            self.assertEqual(systemui_plugin_mod.patch_decompiled_plugin(hb, mode="header_bar"), 0)

            # 2. Removed full_mod must be rejected
            with self.assertRaises(ValueError):
                systemui_plugin_mod.patch_decompiled_plugin(hb, mode="full_mod")

            # 3. Missing device_controls_entry.xml must fail clearly
            empty = Path(tmp) / "empty"
            (empty / "res" / "values").mkdir(parents=True)
            with self.assertRaises(FileNotFoundError):
                systemui_plugin_mod.patch_decompiled_plugin(empty, mode="header_bar")

    def test_patch_fps_list_90_and_1(self):
        script = ROOT / "templates" / "fps-list" / "patch_fps_list.sh"
        with tempfile.TemporaryDirectory() as tmp:
            # 1. Standard 120/60 -> 120/90/1/60
            src = Path(tmp) / "annibale.xml"
            out = Path(tmp) / "annibale_out.xml"
            src.write_text(
                '<?xml version="1.0" encoding="utf-8"?>\n'
                '<features>\n'
                '    <integer name="smart_fps_value">120</integer>\n'
                '    <integer-array name="fpsList">\n'
                '        <item>120</item>\n'
                '        <item>60</item>\n'
                '    </integer-array>\n'
                '</features>\n',
                encoding="utf-8",
            )
            r = subprocess.run(["sh", str(script), str(src), str(out)], check=False)
            self.assertEqual(r.returncode, 0)
            patched = out.read_text(encoding="utf-8")
            self.assertIn(
                '    <integer-array name="fpsList">\n'
                '        <item>120</item>\n'
                '        <item>90</item>\n'
                '        <item>1</item>\n'
                '        <item>60</item>\n'
                '    </integer-array>',
                patched,
            )

            # 2. Idempotency (both 90 and 1 already present -> exit 3)
            out2 = Path(tmp) / "annibale_out2.xml"
            r2 = subprocess.run(["sh", str(script), str(out), str(out2)], check=False)
            self.assertEqual(r2.returncode, 3)
            self.assertFalse(out2.exists())

            # 3. Partial list (already has 90, missing 1)
            part = Path(tmp) / "part.xml"
            part_out = Path(tmp) / "part_out.xml"
            part.write_text(
                '<features>\n'
                '    <integer-array name="fpsList">\n'
                '        <item>120</item>\n'
                '        <item>90</item>\n'
                '        <item>60</item>\n'
                '    </integer-array>\n'
                '</features>\n',
                encoding="utf-8",
            )
            r3 = subprocess.run(["sh", str(script), str(part), str(part_out)], check=False)
            self.assertEqual(r3.returncode, 0)
            ptxt = part_out.read_text(encoding="utf-8")
            self.assertEqual(ptxt.count("<item>90</item>"), 1)
            self.assertEqual(ptxt.count("<item>1</item>"), 1)

            # 4. Missing fpsList -> exit 2
            nofps = Path(tmp) / "nofps.xml"
            nofps_out = Path(tmp) / "nofps_out.xml"
            nofps.write_text("<features></features>\n", encoding="utf-8")
            r4 = subprocess.run(["sh", str(script), str(nofps), str(nofps_out)], check=False)
            self.assertEqual(r4.returncode, 2)
            self.assertFalse(nofps_out.exists())

    def test_patch_device_features_disable_ota_validate(self):
        script = ROOT / "templates" / "fps-list" / "patch_fps_list.sh"
        with tempfile.TemporaryDirectory() as tmp:
            src = Path(tmp) / "annibale.xml"
            src.write_text(
                '<features>\n'
                '    <integer-array name="fpsList">\n'
                '        <item>120</item>\n'
                '        <item>60</item>\n'
                '    </integer-array>\n'
                '    <bool name="support_ota_validate">true</bool>\n'
                '</features>\n',
                encoding="utf-8",
            )
            # 1. OTA only (leaves fpsList untouched)
            out_ota = Path(tmp) / "ota_only.xml"
            r = subprocess.run(["sh", str(script), "--disable-ota-validate", str(src), str(out_ota)], check=False)
            self.assertEqual(r.returncode, 0)
            txt = out_ota.read_text(encoding="utf-8")
            self.assertIn('<bool name="support_ota_validate">false</bool>', txt)
            self.assertNotIn("<item>90</item>", txt)
            # Idempotent -> exit 3
            out_ota2 = Path(tmp) / "ota_only2.xml"
            r2 = subprocess.run(["sh", str(script), "--disable-ota-validate", str(out_ota), str(out_ota2)], check=False)
            self.assertEqual(r2.returncode, 3)

            # 2. Both --add-fps-90-1 and --disable-ota-validate
            out_both = Path(tmp) / "both.xml"
            r3 = subprocess.run(
                ["sh", str(script), "--add-fps-90-1", "--disable-ota-validate", str(src), str(out_both)],
                check=False,
            )
            self.assertEqual(r3.returncode, 0)
            btxt = out_both.read_text(encoding="utf-8")
            self.assertIn('<bool name="support_ota_validate">false</bool>', btxt)
            self.assertIn("<item>90</item>", btxt)
            self.assertIn("<item>1</item>", btxt)

    def test_hyperos4_systemui_mods_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / "sysui"
            (root / "smali" / "com" / "android" / "systemui" / "controlcenter" / "policy").mkdir(parents=True)
            (root / "smali_classes2" / "com" / "android" / "systemui" / "navigationbar" / "views").mkdir(parents=True)
            (root / "smali_classes2" / "com" / "android" / "systemui" / "qs").mkdir(parents=True)
            (root / "smali_classes2" / "com" / "android" / "systemui" / "statusbar" / "notification" / "utils").mkdir(parents=True)
            (root / "smali_classes3" / "com" / "miui" / "systemui" / "modulesettings").mkdir(parents=True)
            (root / "smali_classes3" / "com" / "miui" / "systemui" / "notification").mkdir(parents=True)

            (root / "smali/com/android/systemui/controlcenter/policy/MiuiNetworkController.smali").write_text(
                ".method public final listenDataUsage()V\n"
                "    invoke-virtual {v0}, Lcom/android/systemui/controlcenter/policy/ControlCenterControllerImpl;->isUseControlCenter()Z\n\n"
                "    move-result v0\n\n"
                "    const/4 v1, 0x0\n\n"
                "    if-eqz v0, :cond_0\n\n"
                "    sget-boolean v0, Lmiuix/os/Build;->IS_INTERNATIONAL_BUILD:Z\n"
                ".end method\n",
                encoding="utf-8",
            )
            (root / "smali_classes2/com/android/systemui/navigationbar/views/NavigationBar.smali").write_text(
                ".method public final setImeWindowStatus(IIIZ)V\n"
                "    iget-boolean p4, p4, Lcom/android/systemui/navigationbar/gestural/EdgeBackGestureHandler;->mInGestureNavMode:Z\n\n"
                "    if-eqz p4, :cond_0\n\n"
                "    sget-boolean p4, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
                "    if-nez p4, :cond_0\n"
                ".end method\n",
                encoding="utf-8",
            )
            (root / "smali_classes2/com/android/systemui/qs/MiuiNotificationHeaderView.smali").write_text(
                ".method public final onFinishInflate()V\n"
                "    invoke-virtual {p0}, Lcom/android/systemui/qs/MiuiNotificationHeaderView;->updateCarrierText$1()V\n\n"
                "    return-void\n"
                ".end method\n",
                encoding="utf-8",
            )
            (root / "smali_classes2/com/android/systemui/statusbar/notification/utils/FocusUtils.smali").write_text(
                ".method public static isFocusNotification(Landroid/app/Notification;)Z\n"
                "    .locals 3\n\n"
                "    const/4 v0, 0x0\n\n"
                "    if-nez p0, :cond_1\n\n"
                "    if-eqz p0, :cond_0\n\n"
                "    :cond_0\n    return v0\n\n"
                "    :cond_1\n    const/4 p0, 0x1\n    return p0\n"
                ".end method\n",
                encoding="utf-8",
            )
            (root / "smali_classes3/com/miui/systemui/modulesettings/NotificationSettings.smali").write_text(
                ".field public static final URI_AGGREGATE:Landroid/net/Uri;\n"
                "    sput-object v0, Lcom/miui/systemui/modulesettings/NotificationSettings;->URI_AGGREGATE:Landroid/net/Uri;\n\n"
                "    return-void\n",
                encoding="utf-8",
            )
            (root / "smali_classes3/com/miui/systemui/SettingsManager.smali").write_text(
                ".field public final notifStyleListeners:Ljava/util/List;\n"
                "    invoke-virtual {p0, v7, v0}, Lcom/miui/systemui/SettingsManager;->registerObserver(Landroid/net/Uri;Lkotlin/jvm/functions/Function0;)V\n\n"
                "    return-void\n"
                "    invoke-virtual {p0}, Lcom/miui/systemui/SettingsManager;->onWakeupForNotificationChanged()V\n"
                ".method public final onWakeupForNotificationChanged()V\n.end method\n",
                encoding="utf-8",
            )
            (root / "smali_classes3/com/miui/systemui/notification/NotificationSettingsHelper.smali").write_text(
                ".method public static showGoogleStyle()Z\n.end method\n",
                encoding="utf-8",
            )

            edits = hyperos4_systemui_mods.patch_hyperos4_systemui_smali(
                root, dimen_id_map={"0x7f071956": "0x7f072222"}
            )
            self.assertGreater(edits, 45)
            self.assertIn("const/4 v1, 0x1", (root / "smali/com/android/systemui/controlcenter/policy/MiuiNetworkController.smali").read_text())
            self.assertIn("if-eqz p4, :cond_0\n", (root / "smali_classes2/com/android/systemui/navigationbar/views/NavigationBar.smali").read_text())
            self.assertIn("HeaderWeather;->attach", (root / "smali_classes2/com/android/systemui/qs/MiuiNotificationHeaderView.smali").read_text())
            self.assertIn("ShadeNotificationPolicy;->useOriginalCard", (root / "smali_classes2/com/android/systemui/statusbar/notification/utils/FocusUtils.smali").read_text())
            self.assertIn("0x7f072222", (root / "smali_classes5/com/mod/dualsignal/TypeSideLayout.smali").read_text())
            self.assertTrue((root / "smali_classes6/com/miui/systemui/SettingsManager$13.smali").is_file())
            self.assertTrue((root / "smali_classes7/com/miui/systemui/mi17/OwnerPrivacyHost.smali").is_file())
            # Verify idempotency
            self.assertEqual(
                hyperos4_systemui_mods.patch_hyperos4_systemui_smali(root, dimen_id_map={"0x7f071956": "0x7f072222"}),
                0,
            )

    def test_nothing_plugin_freestyle_helper(self):
        script = ROOT / "scripts" / "core" / "nothing_plugin.sh"
        log_sh = ROOT / "scripts" / "core" / "logging.sh"
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            fake_zip = t / "np.zip"
            os3_apk = t / "os3.apk"
            os4_apk = t / "os4.apk"
            for apk_path, marker in ((os3_apk, b"os3-manifest"), (os4_apk, b"os4-manifest")):
                with zipfile.ZipFile(apk_path, "w") as zf:
                    zf.writestr("AndroidManifest.xml", marker)
            with zipfile.ZipFile(fake_zip, "w") as zf:
                zf.write(os3_apk, "files/OS3/MIUISystemUIPlugin.apk")
                zf.write(os4_apk, "files/OS4/MIUISystemUIPlugin.apk")

            def run_fn(cmd: str) -> subprocess.CompletedProcess[str]:
                return subprocess.run(
                    ["bash", "-c", f'source "{log_sh}" && source "{script}" && {cmd}'],
                    capture_output=True,
                    text=True,
                )

            # OS detection
            self.assertEqual(run_fn('detect_nothing_plugin_os "OS3.0.303.0.WMCMIXM"').stdout.strip(), "OS3")
            self.assertEqual(run_fn('detect_nothing_plugin_os "OS4.0.2.0.XPKTWXM"').stdout.strip(), "OS4")
            self.assertEqual(run_fn('detect_nothing_plugin_os "OS2.0.100.0.VMCMIXM"').stdout.strip(), "")

            # API < 35 rejected with exit code 2
            out_skip = t / "skip.apk"
            r_old = run_fn(f'install_nothing_plugin_freestyle "OS3.0.1.0" 34 "{out_skip}" "{fake_zip}"')
            self.assertEqual(r_old.returncode, 2)
            self.assertFalse(out_skip.exists())

            # Non-OS3/OS4 rejected with exit code 2
            r_os2 = run_fn(f'install_nothing_plugin_freestyle "OS2.0.100.0" 35 "{out_skip}" "{fake_zip}"')
            self.assertEqual(r_os2.returncode, 2)
            self.assertFalse(out_skip.exists())

            # OS3 extraction on API 35
            out_os3 = t / "out_os3.apk"
            r_os3 = run_fn(f'install_nothing_plugin_freestyle "OS3.0.303.0.WMCMIXM" 35 "{out_os3}" "{fake_zip}"')
            self.assertEqual(r_os3.returncode, 0, r_os3.stdout + r_os3.stderr)
            with zipfile.ZipFile(out_os3) as zf:
                self.assertEqual(zf.read("AndroidManifest.xml"), b"os3-manifest")

            # OS4 extraction on API 37
            out_os4 = t / "out_os4.apk"
            r_os4 = run_fn(f'install_nothing_plugin_freestyle "OS4.0.2.0.XPKTWXM" 37 "{out_os4}" "{fake_zip}"')
            self.assertEqual(r_os4.returncode, 0, r_os4.stdout + r_os4.stderr)
            with zipfile.ZipFile(out_os4) as zf:
                self.assertEqual(zf.read("AndroidManifest.xml"), b"os4-manifest")

            # Fallback mirror test when primary URL fails (matching expected SHA-256)
            import hashlib
            fake_sha = hashlib.sha256(fake_zip.read_bytes()).hexdigest()
            fb_tools = t / "fb_tools"
            fb_out = t / "fb_out.apk"
            r_fb = run_fn(
                f'TOOLS_DIR="{fb_tools}" '
                f'NOTHING_PLUGIN_ZIP_SHA256="{fake_sha}" '
                f'NOTHING_PLUGIN_OS4_SHA256="{hashlib.sha256(os4_apk.read_bytes()).hexdigest()}" '
                f'NOTHING_PLUGIN_URL="http://127.0.0.1:9/nonexistent" '
                f'NOTHING_PLUGIN_FALLBACK_URL="file://{fake_zip}" '
                f'install_nothing_plugin_freestyle "OS4.0.2.0.XPKTWXM" 37 "{fb_out}"'
            )
            self.assertEqual(r_fb.returncode, 0, r_fb.stdout + r_fb.stderr)
            self.assertIn("fallback mirror", r_fb.stdout + r_fb.stderr)
            with zipfile.ZipFile(fb_out) as zf:
                self.assertEqual(zf.read("AndroidManifest.xml"), b"os4-manifest")

    def test_workflow_dispatch_inputs_valid(self):
        import re

        wf = ROOT / ".github" / "workflows" / "patch.yml"
        text = wf.read_text(encoding="utf-8")
        lines = text.splitlines()
        in_inputs = False
        declared = []
        for line in lines:
            if line == "    inputs:":
                in_inputs = True
                continue
            if in_inputs:
                if line.startswith("jobs:"):
                    break
                m = re.match(r"^      ([a-zA-Z0-9_-]+):$", line)
                if m:
                    declared.append(m.group(1))
        self.assertEqual(len(declared), len(set(declared)), "Duplicate workflow_dispatch inputs")
        self.assertLessEqual(len(declared), 25, f"GitHub Actions limit is 25 inputs, got {len(declared)}")
        referenced = set(re.findall(r"inputs\.([a-zA-Z0-9_-]+)", text))
        missing = referenced - set(declared)
        self.assertEqual(missing, set(), f"Workflow references undeclared inputs: {sorted(missing)}")

    def test_cn_notif_hyperos4_and_powerkeeper(self):
        import importlib.util

        pk_spec = importlib.util.spec_from_file_location(
            "powerkeeper_notif_fix", ROOT / "scripts" / "patches" / "powerkeeper_notif_fix.py"
        )
        pk_mod = importlib.util.module_from_spec(pk_spec)
        assert pk_spec.loader is not None
        pk_spec.loader.exec_module(pk_mod)

        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            # --- miui-services.jar HyperOS 4 new hook points ---
            ms = t / "ms"
            greeze_dir = ms / "smali_classes2" / "com" / "miui" / "server" / "greeze"
            greeze_dir.mkdir(parents=True)
            (greeze_dir / "PolicyManagerConfig.smali").write_text(
                """.class public Lcom/miui/server/greeze/PolicyManagerConfig;
.method public static isCnModel()Z
    .locals 1
    sget-boolean v0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z
    return v0
.end method
.method public static setCnModel(Z)V
    .locals 0
    sput-boolean p0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z
    return-void
.end method
""",
                encoding="utf-8",
            )
            (greeze_dir / "DomesticPolicyManager.smali").write_text(
                """.class public Lcom/miui/server/greeze/DomesticPolicyManager;
.method public deferBroadcast(Ljava/lang/String;)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method
""",
                encoding="utf-8",
            )
            (greeze_dir / "InternationalPolicyManager.smali").write_text(
                """.class public Lcom/miui/server/greeze/InternationalPolicyManager;
.method private isPushApp(Ljava/lang/String;)Z
    .locals 5
    const/4 v3, 0x6
    const/4 v4, 0x0
    if-ge v2, v3, :cond_1
    return v4
    :cond_1
    const/4 v4, 0x1
    return v4
.end method
""",
                encoding="utf-8",
            )
            power_dir = greeze_dir / "power"
            power_dir.mkdir()
            (power_dir / "PolicyMaker.smali").write_text(
                """.class public Lcom/miui/server/greeze/power/PolicyMaker;
.method private isGoogleApps(Ljava/lang/String;)Z
    .locals 2
    sget-boolean v1, Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z
    return v1
.end method
""",
                encoding="utf-8",
            )
            (greeze_dir / "GreezeManagerService.smali").write_text(
                """.class public Lcom/miui/server/greeze/GreezeManagerService;
.method public updateGmsNetStatus(Z)Z
    .locals 4
    return p1
.end method
.method private isAllowByGoogleFreeze(ILjava/lang/String;)Z
    .locals 1
    const/4 v0, 0x1
    return v0
.end method
.method isAllowBroadcast(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)Z
    .locals 2
    const-string v0, "com.google.android.gms"
    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :cond_c
    iget-boolean v0, p0, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z
    if-nez v0, :cond_c
    return v1
    :cond_c
    const/4 v1, 0x1
    return v1
.end method
""",
                encoding="utf-8",
            )
            # Non-hardcoded inner class number ($99 instead of $11)
            (greeze_dir / "GreezeManagerService$99.smali").write_text(
                """.class Lcom/miui/server/greeze/GreezeManagerService$99;
.method public run()V
    .locals 2
    const-string v0, "com.google.android.gms"
    iget-object v1, p0, Lcom/miui/server/greeze/GreezeManagerService$99;->val$pkgName:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_3
    return-void
    :cond_3
    return-void
.end method
""",
                encoding="utf-8",
            )
            (greeze_dir / "AurogonImmobulusMode.smali").write_text(
                """.class public Lcom/miui/server/greeze/AurogonImmobulusMode;
.method public triggerQuickFreezeAction(I)V
    .locals 3
    const-string v1, "com.google.android.gms"
    iget-object v2, v0, Lcom/miui/server/greeze/AurogonAppInfo;->mPackageName:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :cond_1
    iget-object v1, p0, Lcom/miui/server/greeze/AurogonImmobulusMode;->mGreezeService:Lcom/miui/server/greeze/GreezeManagerService;
    iget-boolean v1, v1, Lcom/miui/server/greeze/GreezeManagerService;->mScreenOn:Z
    if-eqz v1, :cond_1
    return-void
    :cond_1
    return-void
.end method
""",
                encoding="utf-8",
            )
            wp = ms / "smali_classes2" / "com" / "miui" / "server" / "WakePathChecker.smali"
            wp.write_text(
                """.class public Lcom/miui/server/WakePathChecker;
.method public check()Z
    .locals 6
    sget-boolean v5, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    return v5
.end method
""",
                encoding="utf-8",
            )

            edits = cn_notification_fix.patch_miui_services(ms, mode="fcm_surgical")
            self.assertGreaterEqual(edits, 11)
            # Hook injected into smali_classes2 (alongside GreezeManagerService)
            self.assertTrue((ms / "smali_classes2" / "com" / "miui" / "server" / "notiffix" / "CnNotifFixHook.smali").is_file())
            self.assertIn("resolveCnModel", (greeze_dir / "PolicyManagerConfig.smali").read_text())
            self.assertIn("resolveSetCnModel", (greeze_dir / "PolicyManagerConfig.smali").read_text())
            self.assertIn("keepGms()Z", (greeze_dir / "DomesticPolicyManager.smali").read_text())
            self.assertIn("const/4 v3, 0x1", (greeze_dir / "InternationalPolicyManager.smali").read_text())
            self.assertIn("cond_xiaomios_pm_global", (power_dir / "PolicyMaker.smali").read_text())
            gms_text = (greeze_dir / "GreezeManagerService.smali").read_text()
            self.assertIn("cond_xiaomios_gms_net", gms_text)
            self.assertIn("isProtectedGmsPackage", gms_text)
            self.assertIn("cond_xiaomios_gms_bc", gms_text)
            self.assertIn("cond_xiaomios_gms_run", (greeze_dir / "GreezeManagerService$99.smali").read_text())
            self.assertIn("cond_xiaomios_qf_scron", (greeze_dir / "AurogonImmobulusMode.smali").read_text())
            self.assertIn("CnNotifFixHook;->bypassBg()Z", wp.read_text())
            # Full idempotency
            self.assertEqual(cn_notification_fix.patch_miui_services(ms, mode="fcm_surgical"), 0)

            # --- PowerKeeper.apk smali patcher (A14-A17) ---
            pk = t / "pk"
            pk_utils = pk / "smali" / "com" / "miui" / "powerkeeper" / "utils"
            pk_cloud = pk / "smali" / "com" / "miui" / "powerkeeper" / "cloudcontrol"
            pk_millet = pk / "smali" / "com" / "miui" / "powerkeeper" / "millet"
            for d in (pk_utils, pk_cloud, pk_millet):
                d.mkdir(parents=True)
            gms_obs = pk_utils / "GmsObserver.smali"
            gms_obs.write_text(
                """.class public Lcom/miui/powerkeeper/utils/GmsObserver;
.method updateFrameworkGmsNetStatus(Z)Z
    .locals 12
    const-string p0, "PowerKeeper.GMS"
    return p1
.end method
.method private isGmsControlEnabled()Z
    .locals 2
    iget-object v0, p0, Lcom/miui/powerkeeper/utils/GmsObserver;->mContext:Landroid/content/Context;
    const/4 v0, 0x1
    return v0
.end method
""",
                encoding="utf-8",
            )
            cloud = pk_cloud / "CloudUpdateHideMode.smali"
            cloud.write_text(
                """.class public Lcom/miui/powerkeeper/cloudcontrol/CloudUpdateHideMode;
.method private update()V
    .locals 9
    sget-boolean v3, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    xor-int/2addr v3, v8
    return-void
.end method
""",
                encoding="utf-8",
            )
            millet = pk_millet / "MilletConfig.smali"
            millet.write_text(
                """.class public Lcom/miui/powerkeeper/millet/MilletConfig;
.method public static isGlobal()Z
    .locals 1
    sget-boolean v0, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    return v0
.end method
""",
                encoding="utf-8",
            )

            pk_edits = pk_mod.patch_powerkeeper_smali(pk)
            self.assertEqual(pk_edits, 5)
            self.assertTrue((pk / "smali" / "com" / "miui" / "powerkeeper" / "notiffix" / "PowerKeeperNotifHook.smali").is_file())
            obs_text = gms_obs.read_text()
            self.assertIn("cond_xiaomios_pk_net", obs_text)
            self.assertIn("cond_xiaomios_pk_ctrl", obs_text)
            self.assertIn("cond_xiaomios_hide_gms", cloud.read_text())
            self.assertIn("PowerKeeperNotifHook;->bypassBg()Z", millet.read_text())
            # Full idempotency
            self.assertEqual(pk_mod.patch_powerkeeper_smali(pk), 0)

    def test_materials_release_urls(self):
        fcm_sh = (ROOT / "scripts" / "core" / "cn_fcm_fix.sh").read_text(encoding="utf-8")
        np_sh = (ROOT / "scripts" / "core" / "nothing_plugin.sh").read_text(encoding="utf-8")
        self.assertIn("releases/download/materials", fcm_sh)
        self.assertIn("bca7785926102109584a3bc1e6161ed99456b0700b90824f878d90c485037b19", fcm_sh)
        self.assertIn(
            "https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/materials/NothingPlugin_FreeStyle_1.0.zip",
            np_sh,
        )


    def test_kaorios_2062_hooks_relocation_abi_and_idempotency(self):
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            # Fake disassembled v2.0.6.2 payload
            payload = t / "payload"
            hook_file = payload / "smali" / "android" / "security" / "kaorios" / "KaoriosHook.smali"
            hook_file.parent.mkdir(parents=True)
            hook_file.write_text(
                """.class public final Landroid/security/kaorios/KaoriosHook;
.method public static initContext(Landroid/content/Context;)V
    .locals 0
    return-void
.end method
.method public static hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
.method public static initGenerateSoftwareKeyPair(Ljava/lang/Object;)Ljava/security/KeyPair;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
.method public static CertificateChainIfNeeded([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    .locals 0
    return-object p0
.end method
.method public static declared-synchronized initSystemServer()V
    .locals 0
    return-void
.end method
""",
                encoding="utf-8",
            )
            helper = payload / "smali" / "com" / "kousei" / "framework" / "Helper.smali"
            helper.parent.mkdir(parents=True)
            helper.write_text(".class public Lcom/kousei/framework/Helper;\n", encoding="utf-8")

            # Fake framework.jar tree with smali_classes3 (so payload goes into smali_classes4)
            fw_root = t / "fw"
            (fw_root / "smali_classes3").mkdir(parents=True)

            inst = fw_root / "smali" / "android" / "app" / "Instrumentation.smali"
            inst.parent.mkdir(parents=True)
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
            apm = fw_root / "smali" / "android" / "app" / "ApplicationPackageManager.smali"
            apm.write_text(
                """.class public Landroid/app/ApplicationPackageManager;
.method public hasSystemFeature(Ljava/lang/String;I)Z
    .locals 0
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            apm_inner = fw_root / "smali" / "android" / "app" / "ApplicationPackageManager$1.smali"
            apm_inner.write_text(".class Landroid/app/ApplicationPackageManager$1;\n", encoding="utf-8")

            # Use .locals 18 to verify we preserve >15 locals (fixing PenguinOS hardcoded .locals 15 bug)
            # AND emit invoke-static/range {p0 .. p0}
            kpg = fw_root / "smali_classes2" / "android" / "security" / "keystore2" / "AndroidKeyStoreKeyPairGeneratorSpi.smali"
            kpg.parent.mkdir(parents=True)
            kpg.write_text(
                """.class public Landroid/security/keystore2/AndroidKeyStoreKeyPairGeneratorSpi;
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 18
    const/4 v0, 0x0
    return-object v0
.end method
""",
                encoding="utf-8",
            )

            # Arbitrary registers (v6, v7, v8) instead of PenguinOS hardcoded (v2, v3, v4)
            spi = fw_root / "smali_classes2" / "android" / "security" / "keystore2" / "AndroidKeyStoreSpi.smali"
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

            edits_fw = kaorios_2062.patch_framework(fw_root, payload)
            # 2 (Instrumentation overloads) + 1 (APM) + 1 (KeyPairGen) + 1 (KeyStoreSpi) = 5
            self.assertEqual(edits_fw, 5)

            # Payload & hooked classes relocated into fresh smali_classes4
            cls4 = fw_root / "smali_classes4"
            self.assertTrue((cls4 / "android" / "security" / "kaorios" / "KaoriosHook.smali").is_file())
            self.assertTrue((cls4 / "com" / "kousei" / "framework" / "Helper.smali").is_file())
            self.assertTrue((cls4 / "android" / "app" / "ApplicationPackageManager.smali").is_file())
            self.assertTrue((cls4 / "android" / "app" / "ApplicationPackageManager$1.smali").is_file())
            self.assertTrue((cls4 / "android" / "app" / "Instrumentation.smali").is_file())
            self.assertTrue((cls4 / "android" / "security" / "keystore2" / "AndroidKeyStoreKeyPairGeneratorSpi.smali").is_file())
            self.assertTrue((cls4 / "android" / "security" / "keystore2" / "AndroidKeyStoreSpi.smali").is_file())
            self.assertFalse(apm.exists())

            inst_txt = (cls4 / "android" / "app" / "Instrumentation.smali").read_text(encoding="utf-8")
            self.assertIn("invoke-static {p1}, Landroid/security/kaorios/KaoriosHook;->initContext(Landroid/content/Context;)V", inst_txt)
            self.assertIn("invoke-static {p3}, Landroid/security/kaorios/KaoriosHook;->initContext(Landroid/content/Context;)V", inst_txt)

            apm_txt = (cls4 / "android" / "app" / "ApplicationPackageManager.smali").read_text(encoding="utf-8")
            self.assertIn(".locals 1", apm_txt)
            self.assertIn("invoke-static {p1, p2}, Landroid/security/kaorios/KaoriosHook;->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;", apm_txt)

            kpg_txt = (cls4 / "android" / "security" / "keystore2" / "AndroidKeyStoreKeyPairGeneratorSpi.smali").read_text(encoding="utf-8")
            self.assertIn(".locals 18", kpg_txt)
            self.assertIn("invoke-static/range {p0 .. p0}, Landroid/security/kaorios/KaoriosHook;->initGenerateSoftwareKeyPair(Ljava/lang/Object;)Ljava/security/KeyPair;", kpg_txt)

            spi_txt = (cls4 / "android" / "security" / "keystore2" / "AndroidKeyStoreSpi.smali").read_text(encoding="utf-8")
            self.assertIn("invoke-static {v7}, Landroid/security/kaorios/KaoriosHook;->CertificateChainIfNeeded([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;", spi_txt)
            self.assertIn("move-result-object v7", spi_txt)

            # Idempotency check on framework.jar
            self.assertEqual(kaorios_2062.patch_framework(fw_root, payload), 0)

            # services.jar SystemServer.run hook
            sv_root = t / "sv"
            ss = sv_root / "smali_classes2" / "com" / "android" / "server" / "SystemServer.smali"
            ss.parent.mkdir(parents=True)
            ss.write_text(
                """.class public final Lcom/android/server/SystemServer;
.method private run()V
    .locals 2
    invoke-direct {p0, v0}, Lcom/android/server/SystemServer;->startOtherServices(Lcom/android/server/utils/TimingsTraceAndSlog;)V
    return-void
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(kaorios_2062.patch_services(sv_root, payload), 1)
            ss_txt = ss.read_text(encoding="utf-8")
            self.assertIn("invoke-static {}, Landroid/security/kaorios/KaoriosHook;->initSystemServer()V", ss_txt)
            self.assertLess(
                ss_txt.index("initSystemServer()V"),
                ss_txt.index("startOtherServices("),
            )
            # Idempotency check on services.jar
            self.assertEqual(kaorios_2062.patch_services(sv_root, payload), 0)

            # Verify ABI mismatch fails loudly
            bad_payload = t / "bad_payload"
            bad_hook = bad_payload / "smali" / "android" / "security" / "kaorios" / "KaoriosHook.smali"
            bad_hook.parent.mkdir(parents=True)
            bad_hook.write_text(".class public final Landroid/security/kaorios/KaoriosHook;\n", encoding="utf-8")
            with self.assertRaises(ValueError):
                kaorios_2062.verify_payload_abi(sv_root, bad_payload)

            # Verify real vendored kaorios_toolbox_2062/ matches all hook ABIs
            vendored_dir = ROOT / "kaorios_toolbox_2062"
            vendored_smali = vendored_dir / "smali"
            self.assertTrue((vendored_dir / "com.kousei.kaorios.xml").is_file())
            self.assertTrue((vendored_dir / "sepolicy.rule").is_file())
            self.assertTrue((vendored_dir / "version.txt").is_file())
            self.assertTrue((vendored_smali / "android" / "security" / "kaorios" / "KaoriosHook.smali").is_file())
            self.assertEqual(kaorios_2062.verify_payload_abi(fw_root, vendored_smali), 5)
            self.assertEqual(kaorios_2062.verify_payload_abi(sv_root, vendored_smali), 1)

    def test_cn_fcm_fix_materials_fallback(self):
        import hashlib

        log_sh = ROOT / "scripts" / "core" / "logging.sh"
        fcm_sh = ROOT / "scripts" / "core" / "cn_fcm_fix.sh"
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            fake_zip = t / "fcm.zip"
            with zipfile.ZipFile(fake_zip, "w") as zf:
                zf.writestr("tools/patcher.jar", b"dummy")
            fake_sha = hashlib.sha256(fake_zip.read_bytes()).hexdigest()
            tools_dir = t / "tools"

            # 1. Primary fails -> falls back to materials mirror with matching SHA-256
            res = subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; '
                    f'source "{log_sh}"; source "{fcm_sh}"; '
                    f'TOOLS_DIR="{tools_dir}" '
                    f'FCM_FIX_ZIP_URL="http://127.0.0.1:9/nonexistent" '
                    f'FCM_FIX_ZIP_FALLBACK_URL="file://{fake_zip}" '
                    f'FCM_FIX_ZIP_SHA256="{fake_sha}" '
                    f'ensure_fcm_fix_release_zip',
                ],
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stdout + res.stderr)
            self.assertIn("fallback mirror", res.stdout + res.stderr)
            self.assertTrue((tools_dir / "HyperOS_FCM_OnTheFly_Fix-v1.5.zip").is_file())

            # 2. Fallback SHA-256 mismatch -> fails cleanly and does not keep bad zip
            bad_tools = t / "bad_tools"
            res_bad = subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; '
                    f'source "{log_sh}"; source "{fcm_sh}"; '
                    f'TOOLS_DIR="{bad_tools}" '
                    f'FCM_FIX_ZIP_URL="http://127.0.0.1:9/nonexistent" '
                    f'FCM_FIX_ZIP_FALLBACK_URL="file://{fake_zip}" '
                    f'FCM_FIX_ZIP_SHA256="{"0" * 64}" '
                    f'ensure_fcm_fix_release_zip',
                ],
                capture_output=True,
                text=True,
            )
            self.assertNotEqual(res_bad.returncode, 0)
            self.assertFalse((bad_tools / "HyperOS_FCM_OnTheFly_Fix-v1.5.zip").exists())

    def test_vendor_fstab_patcher(self):
        sample = (
            "# comment with avb=vbmeta and overlay should stay untouched\n"
            "system /system ext4 ro,barrier=1,discard wait,avb=vbmeta_system,logical,first_stage_mount,avb_keys=/avb/q-gsi.avbpubkey\n"
            "vendor /vendor erofs ro avb=vbmeta,wait,logical,first_stage_mount\n"
            "/dev/block/bootdevice/by-name/userdata /data f2fs noatime wait,check,fileencryption=aes-256-xts:aes-256-cts:v2,avb\n"
            "overlay /product/overlay overlay ro,lowerdir=/a:/b nofail\n"
            "/dev/block/mapper/mi_ext /mi_ext overlay ro wait\n"
            "overlay /vendor/lib/camera overlay ro,lowerdir=/cam nofail\n"
            "overlay /vendor/etc/audio overlay ro,lowerdir=/aud nofail\n"
            "overlay /vendor/etc/sensor overlay ro,lowerdir=/sen nofail\n"
        )

        # 1. Default: remove_avb only (dfe=False, full_rw=False)
        out1, st1 = vendor_fstab.patch_fstab_text(sample)
        self.assertEqual(st1["avb_removed"], 4)
        self.assertEqual(st1["dfe_replaced"], 0)
        self.assertEqual(st1["overlay_commented"], 0)
        self.assertIn("# comment with avb=vbmeta and overlay", out1)
        self.assertIn("wait,logical,first_stage_mount\n", out1)
        self.assertNotIn("avb_keys=", out1)
        self.assertNotIn(",avb", out1)
        self.assertNotIn("avb=", out1.splitlines()[1])
        self.assertNotIn("avb=", out1.splitlines()[2])
        self.assertIn("fileencryption=aes-256-xts:aes-256-cts:v2", out1)
        self.assertIn("\noverlay /product/overlay overlay", out1)
        # Idempotency
        out1_b, st1_b = vendor_fstab.patch_fstab_text(out1)
        self.assertEqual(out1_b, out1)
        self.assertEqual(st1_b, {"avb_removed": 0, "dfe_replaced": 0, "overlay_commented": 0})

        # 2. All options enabled (remove_avb + dfe + full_rw)
        out2, st2 = vendor_fstab.patch_fstab_text(sample, remove_avb=True, dfe=True, full_rw=True)
        self.assertEqual(st2["avb_removed"], 4)
        self.assertEqual(st2["dfe_replaced"], 1)
        self.assertEqual(st2["overlay_commented"], 2)
        self.assertIn("fileencryptable=aes-256-xts:aes-256-cts:v2", out2)
        self.assertIn("\n#overlay /product/overlay overlay", out2)
        self.assertIn("\n#/dev/block/mapper/mi_ext /mi_ext overlay", out2)
        self.assertIn("\noverlay /vendor/lib/camera overlay", out2)
        self.assertIn("\noverlay /vendor/etc/audio overlay", out2)
        self.assertIn("\noverlay /vendor/etc/sensor overlay", out2)
        # Idempotency
        out2_b, st2_b = vendor_fstab.patch_fstab_text(out2, remove_avb=True, dfe=True, full_rw=True)
        self.assertEqual(out2_b, out2)
        self.assertEqual(st2_b, {"avb_removed": 0, "dfe_replaced": 0, "overlay_commented": 0})

        # 3. Full RW without removing AVB
        out3, st3 = vendor_fstab.patch_fstab_text(sample, remove_avb=False, dfe=False, full_rw=True)
        self.assertEqual(st3["avb_removed"], 0)
        self.assertIn("avb=vbmeta_system", out3)
        self.assertEqual(st3["overlay_commented"], 2)

    def test_vendor_boot_header_cmdline_patcher(self):
        log_sh = ROOT / "scripts" / "core" / "logging.sh"
        vb_sh = ROOT / "scripts" / "core" / "vendor_boot.sh"
        with tempfile.TemporaryDirectory() as tmp:
            header = Path(tmp) / "header"
            # Case 1: existing cmdline with stale verifiedbootstate + bootconfig + separate vendor_bootconfig line
            header.write_text(
                "name=\n"
                "pagesize=4096\n"
                "vendor_bootconfig=keep_me\n"
                "cmdline=console=ttyMSM0,115200n8 androidboot.verifiedbootstate=orange bootconfig\n",
                encoding="utf-8",
            )
            subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; source "{log_sh}"; source "{vb_sh}"; '
                    f'patch_vendor_boot_header_cmdline "{header}" "androidboot.selinux=permissive"',
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            txt = header.read_text(encoding="utf-8")
            self.assertIn("vendor_bootconfig=keep_me\n", txt)
            cmd_line = [ln for ln in txt.splitlines() if ln.startswith("cmdline=")][0]
            self.assertNotIn("verifiedbootstate=orange", cmd_line)
            self.assertIn("androidboot.flash.locked=1", cmd_line)
            self.assertIn("androidboot.verifiedbootstate=green", cmd_line)
            self.assertIn("androidboot.vbmeta.device_state=locked", cmd_line)
            self.assertIn("androidboot.selinux=permissive", cmd_line)
            self.assertTrue(cmd_line.endswith("bootconfig"))
            self.assertLess(cmd_line.index("androidboot.flash.locked=1"), cmd_line.index("bootconfig"))

            # Idempotency check
            subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; source "{log_sh}"; source "{vb_sh}"; '
                    f'patch_vendor_boot_header_cmdline "{header}" "androidboot.selinux=permissive"',
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            self.assertEqual(header.read_text(encoding="utf-8"), txt)

            # Case 2: empty cmdline=
            header2 = Path(tmp) / "header2"
            header2.write_text("cmdline=\npagesize=4096\n", encoding="utf-8")
            subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; source "{log_sh}"; source "{vb_sh}"; '
                    f'patch_vendor_boot_header_cmdline "{header2}"',
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            txt2 = header2.read_text(encoding="utf-8")
            self.assertIn(
                "cmdline=androidboot.flash.locked=1 androidboot.verifiedbootstate=green androidboot.vbmeta.device_state=locked\n",
                txt2,
            )

    def test_vendor_boot_workflow_inputs_valid(self):
        import re

        wf = ROOT / ".github" / "workflows" / "vendor-boot.yml"
        text = wf.read_text(encoding="utf-8")
        declared = []
        in_inputs = False
        for line in text.splitlines():
            if line == "    inputs:":
                in_inputs = True
                continue
            if in_inputs:
                if line.startswith("jobs:"):
                    break
                m = re.match(r"^      ([a-zA-Z0-9_-]+):$", line)
                if m:
                    declared.append(m.group(1))
        self.assertEqual(len(declared), len(set(declared)))
        self.assertLessEqual(len(declared), 25)
        referenced = set(re.findall(r"inputs\.([a-zA-Z0-9_-]+)", text))
        self.assertEqual(referenced - set(declared), set())

    def test_patch_vbmeta_flags_and_validation(self):
        # Valid AVB0 image with flags=0x00 -> 0x03
        raw = b"AVB0" + b"\x00" * 119 + b"\x00" + b"\x00" * 132
        patched, old_f, new_f, changed = patch_vbmeta.patch_vbmeta_bytes(raw)
        self.assertTrue(changed)
        self.assertEqual((old_f, new_f), (0x00, 0x03))
        self.assertEqual(patched[123], 0x03)

        # Idempotent when already 0x03
        patched2, old_f2, new_f2, changed2 = patch_vbmeta.patch_vbmeta_bytes(patched)
        self.assertFalse(changed2)
        self.assertEqual((old_f2, new_f2), (0x03, 0x03))
        self.assertEqual(patched2, patched)

        # Preserves upper reserved bits (e.g. 0x10 -> 0x13) and upgrades 0x02 -> 0x03
        raw_upper = b"AVB0" + b"\x00" * 119 + b"\x12" + b"\x00" * 132
        patched_u, old_u, new_u, changed_u = patch_vbmeta.patch_vbmeta_bytes(raw_upper)
        self.assertTrue(changed_u)
        self.assertEqual((old_u, new_u), (0x12, 0x13))
        self.assertEqual(patched_u[123], 0x13)

        # Rejects invalid magic or truncated input
        with self.assertRaises(ValueError):
            patch_vbmeta.patch_vbmeta_bytes(b"NOPE" + b"\x00" * 200)
        with self.assertRaises(ValueError):
            patch_vbmeta.patch_vbmeta_bytes(b"AVB0" + b"\x00" * 50)

    def test_magiskboot_materials_fallback(self):
        import hashlib

        log_sh = ROOT / "scripts" / "core" / "logging.sh"
        vb_sh = ROOT / "scripts" / "core" / "vendor_boot.sh"
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            fake_apk = t / "Magisk-v31.1.apk"
            with zipfile.ZipFile(fake_apk, "w") as zf:
                zf.writestr("lib/x86_64/libmagiskboot.so", b"#!/bin/sh\necho ok\n")
                zf.writestr("lib/arm64-v8a/libmagiskboot.so", b"#!/bin/sh\necho ok\n")
            fake_sha = hashlib.sha256(fake_apk.read_bytes()).hexdigest()
            tools_dir = t / "tools"

            # 1. Primary fails -> falls back to materials mirror and extracts magiskboot
            res = subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; '
                    f'source "{log_sh}"; source "{vb_sh}"; '
                    f'PATH="/usr/bin:/bin" TOOLS_DIR="{tools_dir}" '
                    f'MAGISK_APK_URL="http://127.0.0.1:9/nonexistent" '
                    f'MAGISK_APK_FALLBACK_URL="file://{fake_apk}" '
                    f'MAGISK_APK_SHA256="{fake_sha}" '
                    f'ensure_magiskboot',
                ],
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stdout + res.stderr)
            self.assertIn("fallback mirror", res.stdout + res.stderr)
            self.assertTrue((tools_dir / "magiskboot").is_file())

            # 2. Fallback SHA-256 mismatch -> fails cleanly and leaves no binary
            bad_tools = t / "bad_tools"
            res_bad = subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; '
                    f'source "{log_sh}"; source "{vb_sh}"; '
                    f'PATH="/usr/bin:/bin" TOOLS_DIR="{bad_tools}" '
                    f'MAGISK_APK_URL="http://127.0.0.1:9/nonexistent" '
                    f'MAGISK_APK_FALLBACK_URL="file://{fake_apk}" '
                    f'MAGISK_APK_SHA256="{"0" * 64}" '
                    f'ensure_magiskboot',
                ],
                capture_output=True,
                text=True,
            )
            self.assertNotEqual(res_bad.returncode, 0)
            self.assertFalse((bad_tools / "magiskboot").exists())

    def test_lunaris_dolby_helper_and_module_packaging(self):
        import hashlib

        log_sh = ROOT / "scripts" / "core" / "logging.sh"
        ld_sh = ROOT / "scripts" / "core" / "lunaris_dolby.sh"
        mod_sh = ROOT / "scripts" / "core" / "module.sh"
        man_sh = ROOT / "scripts" / "core" / "manifest.sh"

        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            fake_apk = t / "LunarisDolby.apk"
            with zipfile.ZipFile(fake_apk, "w") as zf:
                zf.writestr("AndroidManifest.xml", b"dolby-manifest")
            privapp_xml = b'<permissions><privapp-permissions package="org.lunaris.dolby"/></permissions>\n'
            hiddenapi_xml = b'<config><hidden-api-whitelisted-app package="org.lunaris.dolby"/></config>\n'

            fake_zip = t / "LunarisDolby_ProjectZK.zip"
            with zipfile.ZipFile(fake_zip, "w") as zf:
                zf.write(fake_apk, "product/priv-app/LunarisDolby/LunarisDolby.apk")
                zf.writestr("product/etc/permissions/privapp-permissions-dolby.xml", privapp_xml)
                zf.writestr("product/etc/sysconfig/hiddenapi-whitelist-dolby.xml", hiddenapi_xml)

            zip_sha = hashlib.sha256(fake_zip.read_bytes()).hexdigest()
            apk_sha = hashlib.sha256(fake_apk.read_bytes()).hexdigest()
            priv_sha = hashlib.sha256(privapp_xml).hexdigest()
            hid_sha = hashlib.sha256(hiddenapi_xml).hexdigest()

            def run_ld(cmd: str) -> subprocess.CompletedProcess:
                return subprocess.run(
                    ["bash", "-c", f'set -euo pipefail; source "{log_sh}"; source "{ld_sh}"; {cmd}'],
                    capture_output=True,
                    text=True,
                )

            # 1. API < 33 returns exit code 2
            out_skip = t / "out_skip"
            r_skip = run_ld(f'install_lunaris_dolby 32 "{out_skip}" "{fake_zip}"')
            self.assertEqual(r_skip.returncode, 2, r_skip.stdout + r_skip.stderr)
            self.assertFalse(out_skip.exists())

            # 2. Local override on API 33 extracts all 3 files
            out_local = t / "out_local"
            r_local = run_ld(f'install_lunaris_dolby 33 "{out_local}" "{fake_zip}"')
            self.assertEqual(r_local.returncode, 0, r_local.stdout + r_local.stderr)
            self.assertTrue((out_local / "product/priv-app/LunarisDolby/LunarisDolby.apk").is_file())
            self.assertEqual(
                (out_local / "product/etc/permissions/privapp-permissions-dolby.xml").read_bytes(),
                privapp_xml,
            )
            self.assertEqual(
                (out_local / "product/etc/sysconfig/hiddenapi-whitelist-dolby.xml").read_bytes(),
                hiddenapi_xml,
            )

            # 3. Build standalone module zip via build_lunaris_dolby_module.py and verify determinism + sh -n
            mod_zip_1 = t / "LunarisDolby_ProjectZK_mod1.zip"
            mod_zip_2 = t / "LunarisDolby_ProjectZK_mod2.zip"
            builder = ROOT / "scripts" / "core" / "build_lunaris_dolby_module.py"
            r_b1 = subprocess.run(
                [sys.executable, str(builder), "--src-zip", str(fake_zip), "--out", str(mod_zip_1)],
                capture_output=True,
                text=True,
                check=True,
            )
            subprocess.run(
                [sys.executable, str(builder), "--src-zip", str(fake_zip), "--out", str(mod_zip_2)],
                capture_output=True,
                text=True,
                check=True,
            )
            mod_sha = hashlib.sha256(mod_zip_1.read_bytes()).hexdigest()
            self.assertEqual(mod_sha, hashlib.sha256(mod_zip_2.read_bytes()).hexdigest(), "Module ZIP must be deterministic")
            with zipfile.ZipFile(mod_zip_1) as zf:
                mnames = set(zf.namelist())
                self.assertIn("META-INF/com/google/android/update-binary", mnames)
                self.assertIn("META-INF/com/google/android/updater-script", mnames)
                self.assertIn("module.prop", mnames)
                self.assertIn("customize.sh", mnames)
                self.assertIn("system/product/priv-app/LunarisDolby/LunarisDolby.apk", mnames)
                cust_out = t / "mod_customize.sh"
                cust_bytes = zf.read("customize.sh")
                cust_out.write_bytes(cust_bytes)
                self.assertIn(b"check_dolby_hal_compat", cust_bytes)
            subprocess.run(["sh", "-n", str(cust_out)], check=True)
            self.assertIn(mod_sha, r_b1.stdout)

            # 4. Primary URL fails -> falls back to materials module zip (system/product/...) with SHA-256 verification
            fb_tools = t / "fb_tools"
            fb_out = t / "fb_out"
            r_fb = run_ld(
                f'TOOLS_DIR="{fb_tools}" '
                f'LUNARIS_DOLBY_ZIP_SHA256="{zip_sha}" '
                f'LUNARIS_DOLBY_FALLBACK_SHA256="{mod_sha}" '
                f'LUNARIS_DOLBY_APK_SHA256="{apk_sha}" '
                f'LUNARIS_DOLBY_PRIVAPP_XML_SHA256="{priv_sha}" '
                f'LUNARIS_DOLBY_HIDDENAPI_XML_SHA256="{hid_sha}" '
                f'LUNARIS_DOLBY_URL="http://127.0.0.1:9/nonexistent" '
                f'LUNARIS_DOLBY_FALLBACK_URL="file://{mod_zip_1}" '
                f'install_lunaris_dolby 35 "{fb_out}"'
            )
            self.assertEqual(r_fb.returncode, 0, r_fb.stdout + r_fb.stderr)
            self.assertIn("fallback mirror", r_fb.stdout + r_fb.stderr)
            self.assertTrue((fb_out / "product/priv-app/LunarisDolby/LunarisDolby.apk").is_file())
            self.assertEqual(
                (fb_out / "product/etc/permissions/privapp-permissions-dolby.xml").read_bytes(),
                privapp_xml,
            )

            # 5. Fallback SHA-256 mismatch fails cleanly
            bad_tools = t / "bad_tools"
            bad_out = t / "bad_out"
            r_bad = run_ld(
                f'TOOLS_DIR="{bad_tools}" '
                f'LUNARIS_DOLBY_ZIP_SHA256="{"0" * 64}" '
                f'LUNARIS_DOLBY_FALLBACK_SHA256="{"0" * 64}" '
                f'LUNARIS_DOLBY_URL="http://127.0.0.1:9/nonexistent" '
                f'LUNARIS_DOLBY_FALLBACK_URL="file://{mod_zip_1}" '
                f'install_lunaris_dolby 35 "{bad_out}"'
            )
            self.assertNotEqual(r_bad.returncode, 0)
            self.assertFalse((bad_tools / "LunarisDolby_ProjectZK.zip").exists())

            # 5. Universal module packer bundles all 3 files under system/product/...
            work_dir = t / "work"
            work_dir.mkdir()
            import shutil

            shutil.copytree(out_local, work_dir / "lunaris_dolby_payload")
            r_mod = subprocess.run(
                [
                    "bash",
                    "-c",
                    f'set -euo pipefail; '
                    f'export PROJECT_ROOT="{ROOT}" WORK_DIR="{work_dir}"; '
                    f'source "{log_sh}"; source "{man_sh}"; source "{mod_sh}"; '
                    f'create_universal_module 35 15 houji OS3.0.1 none lunaris_dolby local "" 0',
                ],
                capture_output=True,
                text=True,
            )
            self.assertEqual(r_mod.returncode, 0, r_mod.stdout + r_mod.stderr)
            zips = list(work_dir.glob("XiaomiOS-FrameworkPatcher-*.zip"))
            self.assertEqual(len(zips), 1)
            with zipfile.ZipFile(zips[0]) as zf:
                names = set(zf.namelist())
                self.assertIn("system/product/priv-app/LunarisDolby/LunarisDolby.apk", names)
                self.assertIn("system/product/etc/permissions/privapp-permissions-dolby.xml", names)
                self.assertIn("system/product/etc/sysconfig/hiddenapi-whitelist-dolby.xml", names)

    def test_customize_dolby_hal_compat_check(self):
        import re

        cust_txt = (ROOT / "templates" / "universal-module" / "customize.sh").read_text(encoding="utf-8")
        m = re.search(r"(check_dolby_hal_compat\(\) \{.*?\n\})", cust_txt, re.S)
        self.assertIsNotNone(m, "check_dolby_hal_compat() not found in customize.sh")
        fn_src = m.group(1)

        def run_check(root_dir: Path) -> str:
            res = subprocess.run(
                [
                    "sh",
                    "-c",
                    f'ui_print() {{ printf "%s\\n" "$1"; }}; {fn_src}; check_dolby_hal_compat',
                ],
                env={"DOLBY_CHECK_ROOT": str(root_dir), "PATH": "/usr/bin:/bin"},
                capture_output=True,
                text=True,
                check=True,
            )
            return res.stdout + res.stderr

        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)

            # 1. Valid active UUID + matching library .so + stock Dolby app conflict notice
            r1 = t / "r1"
            (r1 / "vendor/etc").mkdir(parents=True)
            (r1 / "vendor/lib64/soundfx").mkdir(parents=True)
            (r1 / "product/priv-app/DolbyAtmos").mkdir(parents=True)
            (r1 / "product/priv-app/LunarisDolby").mkdir(parents=True)
            (r1 / "vendor/etc/audio_effects.xml").write_text(
                '<audio_effects_conf>\n'
                '  <libraries>\n'
                '    <library name="dap" path="libswdap.so"/>\n'
                '  </libraries>\n'
                '  <effects>\n'
                '    <effect name="dap" library="dap" uuid="9d4921da-8225-4f29-aefa-39537a04bcaa"/>\n'
                '  </effects>\n'
                '</audio_effects_conf>\n',
                encoding="utf-8",
            )
            (r1 / "vendor/lib64/soundfx/libswdap.so").write_bytes(b"\x7fELF")
            out1 = run_check(r1)
            self.assertIn("FOUND UUID 9d4921da-8225-4f29-aefa-39537a04bcaa in /vendor/etc/audio_effects.xml (library=dap)", out1)
            self.assertIn("FOUND (/vendor/lib64/soundfx/libswdap.so)", out1)
            self.assertIn("Stock Dolby app/service detected (/product/priv-app/DolbyAtmos)", out1)

            # 2. UUID found, but referenced .so missing
            r2 = t / "r2"
            (r2 / "vendor/etc").mkdir(parents=True)
            (r2 / "vendor/etc/audio_effects.xml").write_text(
                '<audio_effects_conf>\n'
                '  <library path="libswdap_missing.so" name="dap"/>\n'
                '  <effect name="dap" library="dap" uuid="9d4921da-8225-4f29-aefa-39537a04bcaa"/>\n'
                '</audio_effects_conf>\n',
                encoding="utf-8",
            )
            out2 = run_check(r2)
            self.assertIn("FOUND UUID", out2)
            self.assertIn("WARNING: Dolby library 'libswdap_missing.so'", out2)

            # 3. Only commented-out UUID -> treated as NOT found (warns clearly)
            r3 = t / "r3"
            (r3 / "vendor/etc").mkdir(parents=True)
            (r3 / "product/priv-app/LunarisDolby").mkdir(parents=True)
            (r3 / "vendor/etc/audio_effects.xml").write_text(
                '<!-- <effect name="dap" library="dap" uuid="9d4921da-8225-4f29-aefa-39537a04bcaa"/> -->\n',
                encoding="utf-8",
            )
            out3 = run_check(r3)
            self.assertIn("NOT found", out3)
            self.assertNotIn("Stock Dolby app/service detected", out3)

    def test_signature_bypass_corepatch_upgrades(self):
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)

            # framework.jar: register-agnostic unsafeGetCertsWithoutVerification + verifyV2Signature + A13 hidden API whitelist
            fw = t / "fw"
            pp = fw / "smali" / "android" / "content" / "pm" / "PackageParser.smali"
            pp.parent.mkdir(parents=True)
            pp.write_text(
                """.class public Landroid/content/pm/PackageParser;
.method public static collectCertificates(Ljava/lang/String;)V
    .locals 8
    invoke-static {p0, v0, v7}, Landroid/util/apk/ApkSignatureVerifier;->unsafeGetCertsWithoutVerification(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;I)Landroid/content/pm/parsing/result/ParseResult;
    invoke-static/range {v3 .. v5}, Landroid/util/apk/ApkSignatureVerifier;->unsafeGetCertsWithoutVerification(Ljava/lang/String;I)V
    return-void
.end method
""",
                encoding="utf-8",
            )
            asv = fw / "smali" / "android" / "util" / "apk" / "ApkSignatureVerifier.smali"
            asv.parent.mkdir(parents=True)
            asv.write_text(
                """.class public Landroid/util/apk/ApkSignatureVerifier;
.method public static verifySignatures(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;IZ)V
    .locals 10
    invoke-static {v0, v1, v2, v9}, Landroid/util/apk/ApkSignatureVerifier;->verifyV2Signature(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;IZ)V
    return-void
.end method
""",
                encoding="utf-8",
            )
            sc = fw / "smali_classes2" / "com" / "android" / "server" / "SystemConfig.smali"
            sc.parent.mkdir(parents=True)
            sc.write_text(
                """.class public Lcom/android/server/SystemConfig;
.method public isPackageWhitelistedForHiddenApis(Ljava/lang/String;)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )

            # On API 35, isPackageWhitelistedForHiddenApis must stay untouched
            n35 = signature_bypass.patch_framework(fw, 35)
            self.assertEqual(n35, 3)
            self.assertIn("const/4 v7, 0x1\n", pp.read_text())
            self.assertIn("const/4 v5, 0x1\n", pp.read_text())
            self.assertIn("const/4 v9, 0x0\n", asv.read_text())
            self.assertIn("const/4 v0, 0x0", sc.read_text())
            # Idempotent on API 35
            self.assertEqual(signature_bypass.patch_framework(fw, 35), 0)

            # On API 33, isPackageWhitelistedForHiddenApis is forced to 1
            self.assertEqual(signature_bypass.patch_framework(fw, 33), 1)
            self.assertIn("const/4 v0, 0x1", sc.read_text())
            self.assertEqual(signature_bypass.patch_framework(fw, 33), 0)

            # services.jar: pm-scoped checkDowngrade + A13-only AndroidPackage.isPersistent() in pm/
            sv = t / "sv"
            pmsu = sv / "smali_classes2" / "com" / "android" / "server" / "pm" / "PackageManagerServiceUtils.smali"
            pmsu.parent.mkdir(parents=True)
            pmsu.write_text(
                """.class public Lcom/android/server/pm/PackageManagerServiceUtils;
.method public static checkDowngrade(Ljava/lang/Object;)V
    .locals 1
    throw p0
.end method
""",
                encoding="utf-8",
            )
            pm_other = sv / "smali_classes2" / "com" / "android" / "server" / "pm" / "ExtraDowngradeHelper.smali"
            pm_other.write_text(
                """.class public Lcom/android/server/pm/ExtraDowngradeHelper;
.method public static checkDowngrade(Ljava/lang/Object;Z)V
    .locals 1
    throw p0
.end method
""",
                encoding="utf-8",
            )
            unrelated = sv / "smali_classes2" / "com" / "example" / "Other.smali"
            unrelated.parent.mkdir(parents=True)
            unrelated.write_text(
                """.class public Lcom/example/Other;
.method public static checkDowngrade(I)V
    .locals 1
    nop
    return-void
.end method
""",
                encoding="utf-8",
            )
            iph = sv / "smali_classes2" / "com" / "android" / "server" / "pm" / "InstallPackageHelper.smali"
            iph.write_text(
                """.class public Lcom/android/server/pm/InstallPackageHelper;
.method public test(Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .locals 8
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isPersistent()Z
    move-result v6
    return v6
.end method
""",
                encoding="utf-8",
            )
            ams = sv / "smali_classes2" / "com" / "android" / "server" / "am" / "ActivityManagerService.smali"
            ams.parent.mkdir(parents=True)
            ams.write_text(
                """.class public Lcom/android/server/am/ActivityManagerService;
.method public keep(Lcom/android/server/pm/pkg/AndroidPackage;)Z
    .locals 4
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isPersistent()Z
    move-result v2
    return v2
.end method
""",
                encoding="utf-8",
            )

            # API 35 patches both pm/ checkDowngrade classes, leaves unrelated & isPersistent alone
            self.assertEqual(signature_bypass.patch_services(sv, 35), 2)
            self.assertIn("return-void", pmsu.read_text())
            self.assertIn("return-void", pm_other.read_text())
            self.assertIn("nop", unrelated.read_text())
            self.assertNotIn("const/4 v6, 0x0", iph.read_text())
            self.assertNotIn("const/4 v2, 0x0", ams.read_text())

            # API 33 also bypasses isPersistent() in pm/ (NOT in am/)
            self.assertEqual(signature_bypass.patch_services(sv, 33), 1)
            self.assertIn("const/4 v6, 0x0", iph.read_text())
            self.assertNotIn("const/4 v2, 0x0", ams.read_text())
            self.assertEqual(signature_bypass.patch_services(sv, 33), 0)

    def test_miui_extras_freeform_and_content_extension(self):
        with tempfile.TemporaryDirectory() as tmp:
            ms = Path(tmp) / "ms"
            ff = ms / "smali" / "com" / "android" / "server" / "wm" / "MiuiFreeFormStackDisplayStrategy.smali"
            ff.parent.mkdir(parents=True)
            ff.write_text(
                """.class public Lcom/android/server/wm/MiuiFreeFormStackDisplayStrategy;
.method public getMaxMiuiFreeFormStackCount(Ljava/lang/String;Lcom/android/server/wm/MiuiFreeFormActivityStack;)I
    .locals 1
    const/4 v0, 0x2
    return v0
.end method
""",
                encoding="utf-8",
            )
            pp = ms / "smali" / "com" / "android" / "server" / "am" / "ProcessPolicy.smali"
            pp.parent.mkdir(parents=True)
            pp.write_text(
                """.class public Lcom/android/server/am/ProcessPolicy;
.method private updateContentCatcherWhitelist()V
    .locals 10
    sget-boolean v9, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    invoke-static {}, Lmiui/os/Build;->isInternationalBuild()Z
    move-result v4
    return-void
.end method
.method private otherMethod()V
    .locals 2
    sget-boolean v1, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    return-void
.end method
""",
                encoding="utf-8",
            )

            self.assertEqual(miui_extras.patch_max_freeform(ms, 6), 1)
            self.assertIn("const/4 v0, 0x6", ff.read_text())
            self.assertEqual(miui_extras.patch_max_freeform(ms, 6), 0)
            with self.assertRaises(ValueError):
                miui_extras.patch_max_freeform(ms, 0)

            self.assertEqual(miui_extras.patch_unlock_content_extension(ms), 2)
            pp_txt = pp.read_text()
            self.assertIn("const/4 v9, 0x0", pp_txt)
            self.assertIn("const/4 v4, 0x0", pp_txt)
            # otherMethod must stay untouched
            self.assertIn("sget-boolean v1, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z", pp_txt)
            self.assertEqual(miui_extras.patch_unlock_content_extension(ms), 0)

    def test_cn_notification_fix_hyperos4_upgrades(self):
        with tempfile.TemporaryDirectory() as tmp:
            ms = Path(tmp) / "ms"

            # DomesticPolicyManager.CN_DEFER_BROADCAST (register-agnostic v7)
            dm = ms / "smali" / "com" / "miui" / "server" / "greeze" / "DomesticPolicyManager.smali"
            dm.parent.mkdir(parents=True)
            dm.write_text(
                """.class public Lcom/miui/server/greeze/DomesticPolicyManager;
.method public isDeferBroadcast(Ljava/lang/String;)Z
    .locals 8
    sget-object v5, Lcom/miui/server/greeze/DomesticPolicyManager;->CN_DEFER_BROADCAST:Ljava/util/List;
    invoke-interface {v5, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v7
    return v7
.end method
""",
                encoding="utf-8",
            )

            # PolicyMaker ConfigManager.isGlobal (register-agnostic v4)
            pmaker = ms / "smali" / "com" / "miui" / "server" / "greeze" / "power" / "PolicyMaker.smali"
            pmaker.parent.mkdir(parents=True)
            pmaker.write_text(
                """.class public Lcom/miui/server/greeze/power/PolicyMaker;
.method public apply()V
    .locals 5
    sget-boolean v4, Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z
    return-void
.end method
""",
                encoding="utf-8",
            )

            # WakePathChecker & DeviceIdleControllerStubImpl gates
            wp = ms / "smali" / "com" / "android" / "server" / "WakePathChecker.smali"
            wp.parent.mkdir(parents=True)
            wp.write_text(
                """.class public Lcom/android/server/WakePathChecker;
.method public check()Z
    .locals 6
    sget-boolean v5, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    return v5
.end method
""",
                encoding="utf-8",
            )
            di = ms / "smali" / "com" / "android" / "server" / "DeviceIdleControllerStubImpl.smali"
            di.write_text(
                """.class public Lcom/android/server/DeviceIdleControllerStubImpl;
.method public check()Z
    .locals 3
    sget-boolean v2, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
    return v2
.end method
""",
                encoding="utf-8",
            )

            # PolicyManager (non-v0 register v7) & PolicyManagerConfig (sCnModel)
            pm = ms / "smali" / "com" / "miui" / "server" / "greeze" / "PolicyManager.smali"
            pm.write_text(
                """.class public Lcom/miui/server/greeze/PolicyManager;
.method static constructor <clinit>()V
    .locals 8
    const/4 v7, 0x1
    sput-boolean v7, Lcom/miui/server/greeze/PolicyManager;->CN_MODEL:Z
    return-void
.end method
""",
                encoding="utf-8",
            )
            pmc = ms / "smali" / "com" / "miui" / "server" / "greeze" / "PolicyManagerConfig.smali"
            pmc.write_text(
                """.class public Lcom/miui/server/greeze/PolicyManagerConfig;
.method public static isCnModel()Z
    .locals 4
    sget-boolean v3, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z
    return v3
.end method
.method public static setCnModel(Z)V
    .locals 0
    sput-boolean p0, Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z
    return-void
.end method
""",
                encoding="utf-8",
            )

            import shutil

            ms_std = Path(tmp) / "ms_std"
            shutil.copytree(ms, ms_std)

            # fcm_surgical mode injects CnNotifFixHook, patches DomesticPolicyManager, PolicyMaker,
            # WakePathChecker, DeviceIdleControllerStubImpl, and hooks PolicyManagerConfig while
            # PRESERVING legacy PolicyManager.CN_MODEL
            edits_surg = cn_notification_fix.patch_miui_services(ms, mode="fcm_surgical")
            self.assertEqual(edits_surg, 7)
            self.assertIn("const/4 v7, 0x0", dm.read_text())
            self.assertIn("CnNotifFixHook;->keepGms()Z", pmaker.read_text())
            self.assertIn("CnNotifFixHook;->bypassBg()Z", wp.read_text())
            self.assertIn("CnNotifFixHook;->bypassBg()Z", di.read_text())
            self.assertNotIn("const/4 v7, 0x0", pm.read_text())
            self.assertIn("resolveCnModel", pmc.read_text())
            self.assertIn("resolveSetCnModel", pmc.read_text())
            # Idempotent in fcm_surgical mode
            self.assertEqual(cn_notification_fix.patch_miui_services(ms, mode="fcm_surgical"), 0)

            # standard mode statically forces PolicyMaker/WakePath/DeviceIdle/PolicyManager.CN_MODEL/PolicyManagerConfig.sCnModel
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_std, mode="standard"), 7)
            self.assertIn("const/4 v7, 0x0", (ms_std / dm.relative_to(ms)).read_text())
            self.assertIn("const/4 v4, 0x1", (ms_std / pmaker.relative_to(ms)).read_text())
            self.assertIn("const/4 v5, 0x1", (ms_std / wp.relative_to(ms)).read_text())
            self.assertIn("const/4 v2, 0x1", (ms_std / di.relative_to(ms)).read_text())
            self.assertIn("const/4 v7, 0x0", (ms_std / pm.relative_to(ms)).read_text())
            std_pmc = (ms_std / pmc.relative_to(ms)).read_text()
            self.assertIn("const/4 v3, 0x0", std_pmc)
            self.assertIn("const/4 p0, 0x0", std_pmc)
            # Idempotent in standard mode
            self.assertEqual(cn_notification_fix.patch_miui_services(ms_std, mode="standard"), 0)

    def test_nfr_patcher_and_workflow(self):
        import importlib.util
        import re

        nfr_spec = importlib.util.spec_from_file_location(
            "nfr_patcher", ROOT / "scripts" / "patches" / "nfr_patcher.py"
        )
        nfr_mod = importlib.util.module_from_spec(nfr_spec)
        assert nfr_spec.loader is not None
        nfr_spec.loader.exec_module(nfr_mod)

        # 1. Validate nfr.yml workflow_dispatch inputs (<= 25, unique, all referenced exist)
        wf = ROOT / ".github" / "workflows" / "nfr.yml"
        wf_text = wf.read_text(encoding="utf-8")
        lines = wf_text.splitlines()
        in_inputs = False
        declared = []
        for line in lines:
            if line == "    inputs:":
                in_inputs = True
                continue
            if in_inputs:
                if line.startswith("jobs:"):
                    break
                m = re.match(r"^      ([a-zA-Z0-9_-]+):$", line)
                if m:
                    declared.append(m.group(1))
        self.assertEqual(len(declared), len(set(declared)))
        self.assertLessEqual(len(declared), 25)
        self.assertEqual(set(re.findall(r"inputs\.([a-zA-Z0-9_-]+)", wf_text)) - set(declared), set())

        # 2. Validate scripts/core/nfr.sh references NFR fallback release and pinned SHA-256
        nfr_sh = (ROOT / "scripts" / "core" / "nfr.sh").read_text(encoding="utf-8")
        self.assertIn("strong568/XiaomiOS_FrameworkPatcher/releases/download/NFR", nfr_sh)
        self.assertIn("ab70e9eeb471b769ff03b02de434c72ef620ce17144f7e59c72830a7ecf2059b", nfr_sh)

        # 3. Test framework/services smali patching, A17 Build definalize, idempotency, and DEX injection
        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)
            fw = t / "fw"
            (fw / "smali" / "android" / "app").mkdir(parents=True)
            (fw / "smali" / "android" / "os").mkdir(parents=True)
            (fw / "smali" / "android" / "security" / "keystore2").mkdir(parents=True)

            (fw / "smali" / "android" / "app" / "ActivityThread.smali").write_text(
                """.class public Landroid/app/ActivityThread;
.method private handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V
    .locals 2
    iput-object p1, p0, Landroid/app/ActivityThread;->mBoundApplication:Landroid/app/ActivityThread$AppBindData;
    return-void
.end method
""",
                encoding="utf-8",
            )
            (fw / "smali" / "android" / "app" / "ApplicationPackageManager.smali").write_text(
                """.class public Landroid/app/ApplicationPackageManager;
.method public hasSystemFeature(Ljava/lang/String;I)Z
    .locals 0
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            (fw / "smali" / "android" / "os" / "SystemProperties.smali").write_text(
                """.class public Landroid/os/SystemProperties;
.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    const/4 v0, 0x0
    return-object v0
.end method
.method public static get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    return-object p1
.end method
.method public static getBoolean(Ljava/lang/String;Z)Z
    .locals 0
    return p1
.end method
.method public static getInt(Ljava/lang/String;I)I
    .locals 0
    return p1
.end method
""",
                encoding="utf-8",
            )
            (fw / "smali" / "android" / "security" / "keystore2" / "AndroidKeyStoreKeyPairGeneratorSpi.smali").write_text(
                """.class public Landroid/security/keystore2/AndroidKeyStoreKeyPairGeneratorSpi;
.method public generateKeyPair()Ljava/security/KeyPair;
    .locals 0
    const/4 v0, 0x0
    return-object v0
.end method
""",
                encoding="utf-8",
            )
            (fw / "smali" / "android" / "security" / "keystore2" / "AndroidKeyStoreSpi.smali").write_text(
                """.class public Landroid/security/keystore2/AndroidKeyStoreSpi;
.method public engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;
    .locals 4
    aput-object v0, v2, v3
    aput-object v1, v2, v3
    return-object v2
.end method
.method public engineGetCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;
    .locals 1
    const/4 v0, 0x0
    return-object v0
.end method
""",
                encoding="utf-8",
            )
            (fw / "smali" / "android" / "os" / "Build.smali").write_text(
                """.class public Landroid/os/Build;
.field public static final whitelist MODEL:Ljava/lang/String; = "stock"
.field public static final whitelist TIME:J = 0x123L
.field public static final blacklist MODEL_FOR_ATTESTATION:Ljava/lang/String; = "att"
""",
                encoding="utf-8",
            )
            (fw / "smali" / "android" / "os" / "Build$VERSION.smali").write_text(
                """.class public Landroid/os/Build$VERSION;
.field public static final blacklist DEVICE_INITIAL_SDK_INT:I = 0x23
.field public static final whitelist SECURITY_PATCH:Ljava/lang/String; = "2026-01-01"
""",
                encoding="utf-8",
            )

            self.assertEqual(nfr_mod.patch_framework(fw, api_level=37), 14)
            self.assertIn("NativeForgeHook;->init", (fw / "smali" / "android" / "app" / "ActivityThread.smali").read_text())
            self.assertIn("buildCertificateChainWhenRequired", (fw / "smali" / "android" / "security" / "keystore2" / "AndroidKeyStoreSpi.smali").read_text())
            build_text = (fw / "smali" / "android" / "os" / "Build.smali").read_text()
            self.assertIn(".field public static whitelist MODEL:Ljava/lang/String; = null", build_text)
            self.assertIn(".field public static whitelist TIME:J = 0x0L", build_text)
            ver_text = (fw / "smali" / "android" / "os" / "Build$VERSION.smali").read_text()
            self.assertIn(".field public static blacklist DEVICE_INITIAL_SDK_INT:I = 0x23", ver_text)
            # Idempotency
            self.assertEqual(nfr_mod.patch_framework(fw, api_level=37), 0)

            sv = t / "sv"
            (sv / "smali" / "com" / "android" / "server" / "pm").mkdir(parents=True)
            (sv / "smali" / "com" / "android" / "server" / "devicepolicy").mkdir(parents=True)
            (sv / "smali" / "com" / "android" / "server" / "wm").mkdir(parents=True)
            (sv / "smali" / "com" / "android" / "server" / "pm" / "ComputerEngine.smali").write_text(
                """.class public Lcom/android/server/pm/ComputerEngine;
.method public shouldFilterApplication(Lcom/android/server/pm/pkg/PackageStateInternal;ILandroid/content/ComponentName;IIZZ)Z
    .locals 5
    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/ComputerEngine;->isCallerSameApp(Ljava/lang/String;I)Z
    move-result v3
    if-eqz v3, :cond_x
    return v3
    :cond_x
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            (sv / "smali" / "com" / "android" / "server" / "devicepolicy" / "DevicePolicyCacheImpl.smali").write_text(
                """.class public Lcom/android/server/devicepolicy/DevicePolicyCacheImpl;
.method public isScreenCaptureAllowed(I)Z
    .locals 0
    const/4 v0, 0x1
    return v0
.end method
""",
                encoding="utf-8",
            )
            (sv / "smali" / "com" / "android" / "server" / "wm" / "WindowManagerService.smali").write_text(
                """.class public Lcom/android/server/wm/WindowManagerService;
.method public captureDisplay(I)V
    .locals 2
    invoke-interface {v0, v1, p1}, Lcom/android/server/wm/WindowManagerServiceStub;->notAllowCaptureDisplay(Lcom/android/server/wm/RootWindowContainer;I)Z
    move-result v0
    return-void
.end method
""",
                encoding="utf-8",
            )
            (sv / "smali" / "com" / "android" / "server" / "wm" / "WindowState.smali").write_text(
                """.class public Lcom/android/server/wm/WindowState;
.method isSecureLocked()Z
    .locals 0
    const/4 v0, 0x0
    return v0
.end method
.method setSecureLocked(Z)V
    .locals 0
    return-void
.end method
""",
                encoding="utf-8",
            )

            self.assertEqual(nfr_mod.patch_services(sv, disable_secure_flag=True), 5)
            self.assertIn("shouldHideApp", (sv / "smali" / "com" / "android" / "server" / "pm" / "ComputerEngine.smali").read_text())
            self.assertIn("cond_nfr_cap", (sv / "smali" / "com" / "android" / "server" / "wm" / "WindowManagerService.smali").read_text())
            # Idempotency
            self.assertEqual(nfr_mod.patch_services(sv, disable_secure_flag=True), 0)

            # DEX injection appends as classes3.dex and is idempotent
            jar = t / "framework.jar"
            with zipfile.ZipFile(jar, "w") as zf:
                zf.writestr("classes.dex", b"dex\n039\x00orig1")
                zf.writestr("classes2.dex", b"dex\n039\x00orig2")
            dex = t / "classesNative.dex"
            dex.write_bytes(b"dex\n039\x00native")
            self.assertEqual(nfr_mod.inject_new_dex(jar, dex), "classes3.dex")
            self.assertEqual(nfr_mod.inject_new_dex(jar, dex), "classes3.dex")
            with zipfile.ZipFile(jar, "r") as zf:
                self.assertEqual(zf.namelist(), ["classes.dex", "classes2.dex", "classes3.dex"])
                self.assertEqual(zf.read("classes3.dex"), b"dex\n039\x00native")

    def test_nfr_settings_sepolicy_and_apk_protection_remove(self):
        import importlib.util
        import struct

        nfr_spec = importlib.util.spec_from_file_location(
            "nfr_patcher", ROOT / "scripts" / "patches" / "nfr_patcher.py"
        )
        nfr_mod = importlib.util.module_from_spec(nfr_spec)
        assert nfr_spec.loader is not None
        nfr_spec.loader.exec_module(nfr_mod)

        with tempfile.TemporaryDirectory() as tmp:
            t = Path(tmp)

            # 1) Section 6: other_personal_settings.xml insertion + xmlns:settings + idempotency
            other_xml = t / "other_personal_settings.xml"
            other_xml.write_text(
                """<?xml version="1.0" encoding="utf-8"?>
<PreferenceScreen xmlns:android="http://schemas.android.com/apk/res/android">
    <PreferenceCategory
        android:title="@string/miui_special_feature"
        android:key="special_feature_category">
    </PreferenceCategory>
</PreferenceScreen>
""",
                encoding="utf-8",
            )
            self.assertTrue(nfr_mod.patch_other_personal_settings_xml(other_xml))
            out_txt = other_xml.read_text(encoding="utf-8")
            self.assertIn('xmlns:settings="http://schemas.android.com/apk/res-auto"', out_txt)
            self.assertIn('android:key="nativeforgerom_settings"', out_txt)
            self.assertIn("com.android.settings.NativeForge.SpoofSettingsFragment", out_txt)
            self.assertFalse(nfr_mod.patch_other_personal_settings_xml(other_xml))

            # 2) Section 6.3: public.xml allocation & attr lookup
            pub_xml = t / "public.xml"
            pub_xml.write_text(
                """<?xml version="1.0" encoding="utf-8"?>
<resources>
    <public type="attr" name="showRightArrow" id="0x7f0409ab" />
    <public type="xml" name="existing_pref" id="0x7f160010" />
</resources>
""",
                encoding="utf-8",
            )
            self.assertEqual(nfr_mod.lookup_attr_id(pub_xml, "showRightArrow"), 0x7F0409AB)
            self.assertEqual(nfr_mod.register_public_xml_id(pub_xml, "xml", "nativeforgerom_settings"), "0x7f160011")
            # Idempotent re-lookup
            self.assertEqual(nfr_mod.register_public_xml_id(pub_xml, "xml", "nativeforgerom_settings"), "0x7f160011")

            # 3) AXML RES_XML_RESOURCE_MAP_TYPE (0x0180) remap
            resmap_body = struct.pack("<II", 0x010101E1, 0x7F0408FB)
            resmap_chunk = struct.pack("<HHI", 0x0180, 8, 8 + len(resmap_body)) + resmap_body
            fake_axml = struct.pack("<HHI", 0x0003, 8, 8 + len(resmap_chunk)) + resmap_chunk
            remapped = nfr_mod.remap_axml_res_id(fake_axml, 0x7F0408FB, 0x7F0409AB)
            self.assertEqual(struct.unpack_from("<I", remapped, 8 + 8 + 4)[0], 0x7F0409AB)

            # 4) Section 8.2: system_ext_sepolicy.cil in-place replacement (no duplicate rule)
            cil_in = t / "system_ext_sepolicy.cil"
            cil_out = t / "system_ext_sepolicy.cil.out"
            cil_in.write_text(
                "(allow init system_perf_init_exec (file (read open execute)))\n",
                encoding="utf-8",
            )
            active, edits = nfr_mod.patch_system_ext_sepolicy_cil(cil_in, cil_out, fallback_if_missing=True)
            self.assertEqual(active, "system_perf_init_exec")
            self.assertEqual(edits, 1)
            cil_lines = cil_out.read_text(encoding="utf-8").splitlines()
            self.assertEqual(len(cil_lines), 1)
            self.assertIn("execute_no_trans", cil_lines[0])
            # Idempotent
            self.assertEqual(nfr_mod.patch_system_ext_sepolicy_cil(cil_out, cil_out, fallback_if_missing=True)[1], 0)

            # 4b) Section 8.2 fallback type when system_perf_init_exec missing
            cil_fb_in = t / "cil_fb.cil"
            cil_fb_out = t / "cil_fb.cil.out"
            cil_fb_in.write_text(
                "(typeattributeset file_type (foo_exec))\n(typeattributeset exec_type (foo_exec))\n",
                encoding="utf-8",
            )
            active_fb, _ = nfr_mod.patch_system_ext_sepolicy_cil(cil_fb_in, cil_fb_out, fallback_if_missing=True)
            self.assertEqual(active_fb, "nativeforgerom_helper_exec")
            fb_txt = cil_fb_out.read_text(encoding="utf-8")
            self.assertIn("(type nativeforgerom_helper_exec)", fb_txt)
            self.assertIn("(roletype object_r nativeforgerom_helper_exec)", fb_txt)
            self.assertIn("(typeattributeset file_type (nativeforgerom_helper_exec foo_exec))", fb_txt)
            self.assertIn("(typeattributeset system_file_type (nativeforgerom_helper_exec))", fb_txt)

            # 5) Section 8.3: file_contexts & fs_config (auto-detects leading slash)
            fc = t / "system_ext_file_contexts"
            fc.write_text("/system_ext/xbin/foo u:object_r:system_file:s0\n", encoding="utf-8")
            self.assertEqual(nfr_mod.patch_system_ext_file_contexts(fc, fc, "system_perf_init_exec"), 1)
            self.assertIn("/system_ext/xbin/nativeforgehelper u:object_r:system_perf_init_exec:s0", fc.read_text())
            self.assertEqual(nfr_mod.patch_system_ext_file_contexts(fc, fc, "system_perf_init_exec"), 0)

            fs_no_slash = t / "fs_no_slash"
            fs_no_slash.write_text("system_ext/xbin/foo 0 0 0755\n", encoding="utf-8")
            self.assertEqual(nfr_mod.patch_system_ext_fs_config(fs_no_slash, fs_no_slash), 1)
            self.assertIn("\nsystem_ext/xbin/nativeforgehelper 0 0 0755\n", fs_no_slash.read_text())
            self.assertEqual(nfr_mod.patch_system_ext_fs_config(fs_no_slash, fs_no_slash), 0)

            fs_slash = t / "fs_slash"
            fs_slash.write_text("/system_ext/xbin/foo 0 0 0755\n", encoding="utf-8")
            self.assertEqual(nfr_mod.patch_system_ext_fs_config(fs_slash, fs_slash), 1)
            self.assertIn("\n/system_ext/xbin/nativeforgehelper 0 0 0755\n", fs_slash.read_text())

            # 6) signature_bypass apk_protection_remove leaves ApkSignatureVerifier & checkDowngrade untouched
            fw = t / "apr_fw"
            (fw / "smali" / "android" / "util" / "apk").mkdir(parents=True)
            (fw / "smali" / "android" / "content" / "pm").mkdir(parents=True)
            asv = fw / "smali" / "android" / "util" / "apk" / "ApkSignatureVerifier.smali"
            asv_orig = """.class public Landroid/util/apk/ApkSignatureVerifier;
.method public static getMinimumSignatureSchemeVersionForTargetSdk(I)I
    .locals 1
    const/4 v0, 0x2
    return v0
.end method
"""
            asv.write_text(asv_orig, encoding="utf-8")
            sd = fw / "smali" / "android" / "content" / "pm" / "SigningDetails.smali"
            sd.write_text(
                """.class public Landroid/content/pm/SigningDetails;
.method public checkCapability(Landroid/content/pm/SigningDetails;I)Z
    .locals 1
    const/4 v0, 0x0
    return v0
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(signature_bypass.patch_framework(fw, 36, mode="apk_protection_remove"), 1)
            self.assertEqual(asv.read_text(encoding="utf-8"), asv_orig)
            self.assertIn("const/4 v0, 0x1", sd.read_text(encoding="utf-8"))

            sv = t / "apr_sv"
            (sv / "smali" / "com" / "android" / "server" / "pm").mkdir(parents=True)
            pmsu = sv / "smali" / "com" / "android" / "server" / "pm" / "PackageManagerServiceUtils.smali"
            pmsu_orig = """.class public Lcom/android/server/pm/PackageManagerServiceUtils;
.method public static checkDowngrade(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Landroid/content/pm/PackageInfoLite;)V
    .locals 1
    const/4 v0, 0x1
    return-void
.end method
"""
            pmsu.write_text(pmsu_orig, encoding="utf-8")
            rpu = sv / "smali" / "com" / "android" / "server" / "pm" / "ReconcilePackageUtils.smali"
            rpu.write_text(
                """.class public Lcom/android/server/pm/ReconcilePackageUtils;
.method static constructor <clinit>()V
    .locals 1
    const/4 v0, 0x0
    sput-boolean v0, Lcom/android/server/pm/ReconcilePackageUtils;->ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS:Z
    return-void
.end method
""",
                encoding="utf-8",
            )
            self.assertEqual(signature_bypass.patch_services(sv, 36, mode="apk_protection_remove"), 1)
            self.assertEqual(pmsu.read_text(encoding="utf-8"), pmsu_orig)
            self.assertIn("const/4 v0, 0x1", rpu.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
