# XiaomiOS Framework Patcher (MIUI / HyperOS Android 12+)

Bộ công cụ tự động patch framework hợp nhất dành cho **mọi phiên bản MIUI & HyperOS chạy Android 12 trở lên (Android 12, 13, 14, 15, 16, 17+)** — đóng gói thành một module duy nhất tương thích **Magisk, KernelSU, KernelSU-Next, SukiSU-Ultra và APatch**.

## Tính năng hỗ trợ

| Tính năng | Phạm vi Android | Tệp JAR cần thiết | Mô tả |
| :--- | :---: | :--- | :--- |
| **Signature Verification Bypass (CorePatch)** | A12 – A17+ | `framework.jar`, `services.jar`, `miui-services.jar` | Cài APK chưa ký / ký lại / hạ cấp phiên bản, **register-agnostic** xuyên suốt MIUI 13/14 & HyperOS 1/2/3/4: tự động suy diễn register tham số cuối (`verifyV1..V3*`, `unsafeGetCertsWithoutVerification`), quét `checkDowngrade` trên toàn bộ `com/android/server/pm/`, và trên **Android 13 (API ≤ 33)** bổ sung `isPackageWhitelistedForHiddenApis` → `1` + bỏ chặn `AndroidPackage.isPersistent()` trong `com/android/server/pm/` (tham khảo [`PenguinOS/COREPATCH`](https://github.com/lth1503ahihi/PenguinOS/tree/hyperos4-test/bin/package/COREPATCH)) |
| **Kaorios Toolbox 2.0.6.2 (Ổn định — Mặc định, khuyên dùng)** | A12 – A17+ | `framework.jar`, `services.jar` | Đóng gói sẵn thư mục `kaorios_toolbox_2062/` (71 class `smali` giải nén từ `classes.dex` chính chủ `v2.0.6.2`, `com.kousei.kaorios.xml`, `sepolicy.rule`, `version.txt` — tương tự cách tổ chức của `kaorios_toolbox/` 1.0.9). Vá register-agnostic 6 hook (tham khảo [`PenguinOS/KouseiPatcher`](https://github.com/lth1503ahihi/PenguinOS/tree/hyperos4-test/bin/package/KouseiPatcher)), tự di chuyển vào `smali_classes<N+1>` chống tràn DEX, kiểm chứng ABI `KaoriosHook`, tự tải APK + `libkaoripif-*.so` từ [`hzzmonetvn/Kaorios-Toolbox`](https://github.com/hzzmonetvn/Kaorios-Toolbox/releases/tag/v2.0.6.2) (dự phòng tự động về release `materials`) |
| **Kaorios Toolbox 2.0.6.4 (Beta / chưa ổn định)** | A12 – A17+ | `framework.jar`, `services.jar` | Play Integrity Fix, KeyMint / StrongBox / Leaf Attestation, 4-ABI `libkaoripif.so` (16 KB aligned), `sepolicy.rule`, HMA / HideDev / SpoofInstaller — chạy qua engine [`hzzmonetvn/Kaorios-Patcher`](https://github.com/hzzmonetvn/Kaorios-Patcher) & kiểm chứng `verify` trước khi đóng module |
| **Kaorios Toolbox 1.0.9 (Legacy)** | A12 – A17+ | `framework.jar` | Bản cổ điển gọn nhẹ (chỉ cần `framework.jar`): chèn 361 class `com/android/internal/util/kaorios`, vá 4 hook (`ApplicationPackageManager`, `Instrumentation`, `KeyStore2`, `AndroidKeyStoreSpi`) + đóng gói sẵn `KaoriosToolbox.apk` 1.0.9 & `privapp_whitelist` |
| **CN Notification & FCM Fix (ROM CN)** | A12 – A17+ | `services.jar`, `miui-services.jar`, tùy chọn `PowerKeeper.apk` | Khi đầu vào là ROM nội địa Trung Quốc (`--rom-region cn`), tự động áp dụng **FCM Surgical Engine v1.5** (từ [`biplobsd/fcm_notification_fix`](https://github.com/biplobsd/fcm_notification_fix), dự phòng tự động về release `materials` kèm kiểm chứng SHA-256) + lớp Smali **`CnNotifFixHook`** (tắt/bật trực tiếp bằng `persist.sys.notiffix.{enable,keep_gms,bypass_bg,swipe_protect}`: bảo vệ GMS/GSF/Vending trên `GreezeManagerService`/inner runnable/`AurogonFilterManager`/`AurogonImmobulusMode`, điều hướng `PolicyManagerConfig`/`DomesticPolicyManager`/`InternationalPolicyManager`/`PolicyMaker`, mở `WakePathChecker`/`DeviceIdleControllerStubImpl`/`ProcessPolicy`/`AutoStart`/`Recents swipe-kill` cho app có push C2DM). Nếu truyền thêm `PowerKeeper.apk` (`--powerkeeper` hoặc kèm URL trong `miui_systemui_url`), tự động vá DEX-only (`GmsObserver.updateFrameworkGmsNetStatus` & `isGmsControlEnabled`, `CloudUpdateHideMode`, `MilletConfig`) giữ nguyên cert & resource gốc + script runtime `cn_fcm_boot.sh` |
| **Fix Theme & Font Auto-Reset (DRM)** | A12 – A17+ | `miui-framework.jar`, `miui-services.jar` | Sửa triệt để lỗi Xiaomi tự reset theme `.mtz` / font ngoài về mặc định (cả Global & CN): gỡ lệnh gọi `DrmBroadcast` trong `ActivityManagerServiceImpl`, vô hiệu hóa `DrmBroadcast.broadcast()`, `ThemeReceiver.onReceive()` & `ValidateThemeTask.doInBackground()`, đồng thời ép `DrmManager.isLegal()` → `DRM_SUCCESS` & `isPermanentRights()` → `true` (không xóa class nên không gây `NoClassDefFoundError`) |
| **Extended Power Menu (3-Pill HyperOS Glass UI — Hỗ trợ cả ROM gốc!)** | A12 – A17+ | `framework.jar`, `services.jar`, tùy chọn `MiuiSystemUI.apk` | Vá phẫu thuật `IStatusBarService.reboot(I)V` & `StatusBarManagerService.reboot(I)V` (`0`=Reboot, `1`=Safe Mode, `2`=Recovery, `3`=Fastboot, `4`=FastbootD). Nếu truyền thêm `MiuiSystemUI.apk` gốc, tự động vá DEX-only (giữ nguyên 100% resource/alignment) thay giao diện nguồn bằng **Menu 3 thanh trượt kính mờ HyperOS** (**Fastboot / Recovery** · **Tắt nguồn / Khởi động lại** · **Máy bay / Im lặng**) với hiệu ứng kính mờ GPU Blur, rung phản hồi, đàn hồi lò xo và tiếng Việt/Anh tự động — **không cần LSPosed** |
| **HyperOS 4 `MiuiSystemUI.apk` Mod Pack (HyperHT)** | HyperOS 4 (A17) | `MiuiSystemUI.apk` | Bật qua `--hyperos4-systemui-mods` (vá DEX-only, giữ nguyên `resources.arsc` & `META-INF`, tự ánh xạ lại 4 ID `dimen` từ `public.xml`): gồm **HeaderWeather** (thời tiết header), **DualSignal + TypeSideLayout** (2 vạch sóng chồng + icon mạng cạnh cột sóng), **NotifAppIcon** (`notification_use_app_icon`), bộ **`mi17`** (`OwnerPrivacyHost` AON, `KeyguardCardGate`, `ShadeNotificationPolicy`), bật **`listenDataUsage`** trên Global và mở nhánh thanh đáy bàn phím ROM CN (**`NavigationBar.setImeWindowStatus`**) |
| **NothingPlugin FreeStyle 1.0 (`MiuiSystemUIPlugin.apk`)** | HyperOS 3/3.1/4 (A15+) | Không cần file gốc | Bật qua `--systemui-plugin-mode nothing_freestyle` (hoặc `auto` để tự chọn NothingPlugin trên HyperOS 3+/A15+, tự fallback sang `header_bar` ở bản cũ hơn): tự tải `NothingPlugin_FreeStyle_1.0.zip` (kiểm chứng SHA-256, dự phòng tự động về release `materials`), chọn đúng APK **OS3 (`17.1.5.4.0`)** hoặc **OS4 (`18.3.2.57.0`)**, giữ cert gốc Xiaomi nên cần bật kèm **Signature Bypass**; hỗ trợ Header info (tốc độ mạng/nhiệt độ pin/SOT), Mod Menu (giữ nút Edit), Control Center Freestyle, HyperIsland glow, slider bo tròn |
| **LunarisDolby (ProjectZK)** | A13 – A17+ | Không cần file gốc | Bật qua `--lunaris-dolby` (hoặc tích `lunaris_dolby` trên GitHub Actions): tự tải `LunarisDolby_ProjectZK.zip` (kiểm chứng SHA-256, dự phòng tự động về release `materials` — bản trên `materials` là **module flash trực tiếp** đã tích hợp sẵn `customize.sh` tự kiểm tra Dolby HAL), đóng gói vào `system/product/priv-app/LunarisDolby/LunarisDolby.apk` + `privapp-permissions-dolby.xml` + `hiddenapi-whitelist-dolby.xml` (`org.lunaris.dolby`, `minSdk 33` / `targetSdk 36`, không dùng `sharedUserId`, hỗ trợ tiếng Việt). Khi flash, `customize.sh` **tự kiểm tra không chặn** xem ROM có sẵn Dolby HAL UUID `9d4921da-8225-4f29-aefa-39537a04bcaa`, file `.so` trong `soundfx/` và cảnh báo nếu trùng app Dolby gốc. Kiểm tra trước qua `adb shell`: `grep -rn "9d4921da-8225-4f29-aefa-39537a04bcaa" /vendor/etc/ /odm/etc/ 2>/dev/null`. |
| **Control Center Header Bar (`MiuiSystemUIPlugin.apk`)** | A13 – A17+ | `MiuiSystemUIPlugin.apk` | Bật qua `--systemui-plugin-mode header_bar`: thêm thanh **Đồng hồ + Thời tiết + 3 nút `↻` Khởi động lại SystemUI / `⏻` Menu nguồn / `⚙` Cài đặt** lên đầu Trung tâm điều khiển (bấm `⏻` gọi `IWindowManager.showGlobalActions()` mở thẳng Menu 3 thanh trượt trên `MiuiSystemUI.apk` hoặc menu nguồn gốc; không đụng vào `globalactions` nên tương thích rộng xuyên suốt HyperOS 1/2/3/4) |
| **Allow All Rotations (Xoay 360°)** | A12 – A17+ | `framework.jar`, `services.jar` | Cho phép xoay màn hình 180°/360° qua khóa `Settings.System` `allow_all_rotations` (`settings put system allow_all_rotations 1`), giữ nguyên ID tài nguyên theo từng đời ROM |
| **Auto Brightness Min** | A14 – A17+ | `framework.jar`, `services.jar` | Cài đặt ngưỡng độ sáng tự động tối thiểu qua `Settings.System` `auto_brightnes_min_value` (tự động bật kèm `SettingsHelper`) |
| **Refresh Rate `fpsList` (`120, 90, 1, 60`)** | A12 – A17+ | `product/etc/device_features/<codename>.xml` | Bật qua `--add-fps-90-1` kèm `--device-features <xml>` (hoặc `device_features_url` trên GitHub Actions): chèn `90` và `1` vào `<integer-array name="fpsList">` (`120, 90, 1, 60`) và đóng gói trực tiếp vào `system/product/etc/device_features/<codename>.xml` |
| **Disable OTA Update Validate (`support_ota_validate`)** | A12 – A17+ | `product/etc/device_features/<codename>.xml` | **Mặc định bật** khi truyền `--device-features <xml>` / `device_features_url` (tắt bằng `--no-disable-ota-validate` hoặc bỏ tích `disable_ota_validate`): đổi `<bool name="support_ota_validate">true</bool>` → `false` |
| **SettingsHelper** | A12 – A17+ | `framework.jar` | Chèn bộ thư viện `android/preference/{SettingsHelper, CustomUpdater, ColorPicker*}` & `android/widget/WaterBox*` vào `smali_classes<N+1>` mới (không tràn DEX) |
| **Disable Secure Flag** | A12 – A17+ | `services.jar`, `miui-services.jar` | Cho phép chụp ảnh / quay màn hình trong ứng dụng chặn bảo mật |
| **Add Gboard & Enhanced Keyboard** | A12 – A17+ | `miui-services.jar`, `miui-framework.jar` | Thay thế bàn phím Baidu mặc định trên ROM CN bằng Gboard + mở khóa `InputMethodServiceInjector.isImeSupport` (bật thanh nâng bàn phím / clipboard cho Gboard & IME bên thứ 3) |
| **Max Freeform & Unlock ContentExtension** *(CLI)* | A13 – A17+ | `miui-services.jar` | Tách riêng khỏi DSV (chạy qua CLI vì `patch.yml` đã đủ 25/25 input): `--max-freeform <N>` (vd `6`) nâng giới hạn cửa sổ nổi (`MiuiFreeFormStackDisplayStrategy.getMaxMiuiFreeFormStackCount`), `--unlock-content-extension` ép `IS_INTERNATIONAL_BUILD=false` trong `ProcessPolicy.updateContentCatcherWhitelist()` (register-agnostic) để mở ContentExtension trên ROM Global |
| **FakeGApps (microG)** | A12 – A17+ | `services.jar` | Patch chữ ký riêng cho người dùng microG (tùy chọn bật thủ công) |
| **`vendor/etc/fstab.*` Patcher** *(workflow riêng)* | A12 – A17+ | `fstab.*` | **Mặc định** gỡ cờ AVB (`avb`, `avb=*`, `avb_keys=*`); tùy chọn **DFE** (`fileencryption` → `fileencryptable`) và **Full RW** (comment dòng `overlay` cả cột 1 & cột 3, giữ nguyên `camera`/`audio`/`sensor`). *Hỗ trợ dán nhiều URL cách nhau bằng dấu phẩy `,` / khoảng trắng trong `fstab_url` hoặc `fstab_url_2`; giữ nguyên tên gốc. Xuất artifact phân vùng (`*_patched`), không mount qua Magisk/KSU.* |
| **`vendor_boot.img` cmdline & ramdisk `fstab.*` Patcher** *(workflow riêng)* | A12 – A17+ | `vendor_boot.img` | Unpack/repack bằng `magiskboot` (`topjohnwu/Magisk v31.1`, verify SHA-256), chèn cờ `cmdline` (mặc định: `androidboot.flash.locked=1 androidboot.verifiedbootstate=green androidboot.vbmeta.device_state=locked`, chỉ sửa đúng dòng `^cmdline=`), và **mặc định patch luôn `fstab.*` trong `ramdisk.cpio`** theo các cờ `fstab_remove_avb`/`fstab_dfe`/`fstab_full_rw` (giữ nguyên quyền octal, không cần `bbootimg.jar`). |
| **`vbmeta*.img` AVB Patcher** *(workflow riêng)* | A12 – A17+ | `vbmeta*.img` | Kiểm tra magic `AVB0` và set offset `123` `\|= 0x03` (tắt cả `dm-verity` / `hashtree` lẫn `verification`, tham khảo PenguinOS `patch-vbmeta.py`). Hỗ trợ dán nhiều URL (`vbmeta.img`, `vbmeta_system.img`, `vbmeta_vendor.img`). |

## Cách sử dụng

### 1. Chạy qua GitHub Actions (Khuyên dùng — không cần cài đặt)
1. Vào tab **Actions** → chọn **XiaomiOS Universal Framework Patcher (MIUI / HyperOS A12+)** → **Run workflow**.
2. Chọn `android_version` (`auto` tự nhận diện từ DEX hoặc chọn tay `12` .. `17`), `rom_region` (`cn` cho ROM Trung Quốc / `global` cho ROM Quốc tế), `kaorios_mode` (`2.0.6.2` ổn định — mặc định / `2.0.6.4-*` beta / `1.0.9` legacy / `none`), `cn_notification_mode` (`fcm_surgical` khuyên dùng / `standard` / `off`), bật `fix_theme_reset`, nhập `device_codename`, `rom_version` và link tải các file `.jar` (hỗ trợ link trực tiếp hoặc Google Drive).
3. Tích chọn các tính năng cần dùng → chờ build xong và tải file `XiaomiOS-FrameworkPatcher-*.zip` tại **Releases** hoặc **Artifacts**.

### 2. Chạy dòng lệnh (Linux / WSL / macOS)
```bash
# Ví dụ dùng Kaorios Toolbox 2.0.6.2 (ổn định — khuyên dùng) + CN FCM Surgical Fix + Fix Theme Auto-Reset:
./patcher.sh \
  --android auto \
  --rom-region cn \
  --cn-notification-mode fcm_surgical \
  --device munch \
  --version OS4.0.1 \
  --work-dir ./work \
  --disable-signature-verification \
  --kaorios 2.0.6.2 \
  --fix-theme-reset \
  --disable-secure-flag

# Hoặc dùng Kaorios Toolbox 2.0.6.4 (beta / chưa ổn định):
./patcher.sh \
  --android auto \
  --rom-region cn \
  --cn-notification-mode fcm_surgical \
  --device munch \
  --version OS3.0.1 \
  --work-dir ./work \
  --disable-signature-verification \
  --kaorios 2.0.6.4 \
  --kaorios-apk-variant miuix \
  --fix-theme-reset \
  --disable-secure-flag

# Hoặc dùng Kaorios Toolbox 1.0.9 (Legacy) + Fix Theme Auto-Reset:
./patcher.sh \
  --android auto \
  --rom-region cn \
  --device munch \
  --version OS2.0.100 \
  --work-dir ./work \
  --disable-signature-verification \
  --kaorios 1.0.9 \
  --fix-theme-reset
```

- Khi `--rom-region cn` được chọn, **CN Notification & FCM Fix** tự động bật ở chế độ `fcm_surgical` (trừ khi truyền `--cn-notification-mode off` hoặc `--no-cn-notification-fix`).
- Chế độ `fcm_surgical` (khuyên dùng cho HyperOS/MIUI CN): chạy `biplobsd/fcm_notification_fix` v1.5 (bytecode DEX surgical + `LinkageVerifier`) trên `services.jar` + `miui-services.jar`, kèm WebUI chọn chế độ đánh thức theo ứng dụng (`/data/system/fcm_wake.conf`) và script runtime `cn_fcm_boot.sh` (tắt `PowerKeeper` `gms_control`, xóa `iptables/ip6tables gms_wall`, mở khóa Doze/AppOps/freezer cho GMS). Nếu ROM không khớp cấu trúc HyperOS, hệ thống tự fallback sang bộ vá Smali `cn_notification_fix.py --mode fcm_surgical`.
- Chế độ `standard`: dùng bộ vá Smali cổ điển (ép `IS_INTERNATIONAL_BUILD = true` và `PolicyManager.CN_MODEL = false`) kèm script runtime `cn_fcm_boot.sh`.

Xem đầy đủ tùy chọn bằng `./patcher.sh --help`.

## An toàn chống Bootloop
- Tự động giữ nguyên byte-exact các tệp `res/*.mime.types` sau `apktool b` (tránh crash `MediaProvider` trên HyperOS/A15+).
- Tự động xử lý `invoke-custom` trên Android 15 (API 35), kiểm chứng `LinkageVerifier` cho FCM Surgical Engine v1.5, ABI `KaoriosHook` cho Kaorios 2.0.6.2 và `kaorios-patcher verify` cho Kaorios 2.0.6.4.
- Module `customize.sh` tự kiểm tra JAR rỗng, tự chọn `libkaoripif.so` theo 4 ABI (`arm64-v8a`, `armeabi-v7a`, `x86_64`, `x86`), đặt SELinux context chuẩn và dọn sạch ART/dalvik-cache.
- `post-fs-data.sh` giữ no-op để tránh bootloop sớm trên HyperOS/MIUI/Oplus; `service.sh` (kèm `cn_fcm_boot.sh` khi bật CN Notification Fix) chỉ chạy sau `sys.boot_completed=1`.

## Tham khảo & Ghi nhận
- [lth1503ahihi/PenguinOS — KouseiPatcher](https://github.com/lth1503ahihi/PenguinOS/tree/hyperos4-test/bin/package/KouseiPatcher) (tham khảo bộ hook & cấu hình KaoriosToolbox 2.0.6.2 cho HyperOS 4)
- [hzzmonetvn/Kaorios-Toolbox](https://github.com/hzzmonetvn/Kaorios-Toolbox) & [Manual Patch Guide (2.0.6.4+)](https://github.com/hzzmonetvn/Kaorios-Toolbox/blob/main/docs/guide/manual.md)
- [hzzmonetvn/Kaorios-Patcher](https://github.com/hzzmonetvn/Kaorios-Patcher)
- [biplobsd/fcm_notification_fix](https://github.com/biplobsd/fcm_notification_fix) (MIT License — HyperOS FCM OnTheFly Fix v1.5)
- [Jefino9488/FrameworkForgePatcher](https://github.com/Jefino9488/FrameworkForgePatcher) (Non-Commercial Attribution License — `CnNotifFixHook`, HyperOS 4 `PolicyManagerConfig` / `DomesticPolicyManager` / `InternationalPolicyManager` / `WakePathChecker` / `AutoStart` / `ProcessSceneCleaner` & `PowerKeeper` `GmsObserver`/`CloudUpdateHideMode` hook points)
- [ahmadwael/NativeForgeRom](https://github.com/ahmadwael/NativeForgeRom) (Non-Commercial Attribution License — workflow riêng `.github/workflows/nfr.yml` với fallback mirror tại release `NFR`, dựa trên `FrameworkForgePatcher` của Jefino9488)
- [lth1503ahihi/PenguinOS](https://github.com/lth1503ahihi/PenguinOS) (`NOTIFICATION_FIX` A13–A17 — `GmsObserver.isGmsControlEnabled` & `MilletConfig` PowerKeeper patterns)
- [FrameworksForge/FrameworkPatcher](https://github.com/FrameworksForge/FrameworkPatcher)
