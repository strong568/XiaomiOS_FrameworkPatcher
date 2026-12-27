# XiaomiOS Framework Patcher (MIUI / HyperOS Android 12+)

Bộ công cụ tự động patch framework hợp nhất dành cho **mọi phiên bản MIUI & HyperOS chạy Android 12 trở lên (Android 12, 13, 14, 15, 16, 17+)** — đóng gói thành một module duy nhất tương thích **Magisk, KernelSU, KernelSU-Next, SukiSU-Ultra và APatch**.

## Tính năng hỗ trợ

| Tính năng | Phạm vi Android | Tệp JAR cần thiết | Mô tả |
| :--- | :---: | :--- | :--- |
| **Signature Verification Bypass (CorePatch)** | A12 – A17+ | `framework.jar`, `services.jar`, `miui-services.jar` | Cài APK chưa ký / ký lại / hạ cấp phiên bản, hỗ trợ register-agnostic xuyên suốt MIUI 13/14 & HyperOS 1/2/3/4 |
| **Kaorios Toolbox 2.0.6.4** | A12 – A17+ | `framework.jar`, `services.jar` | Play Integrity Fix, KeyMint / StrongBox / Leaf Attestation, 4-ABI `libkaoripif.so` (16 KB aligned), `sepolicy.rule`, HMA / HideDev / SpoofInstaller — chạy qua engine [`hzzmonetvn/Kaorios-Patcher`](https://github.com/hzzmonetvn/Kaorios-Patcher) & kiểm chứng `verify` trước khi đóng module |
| **CN Notification Fix** | A12 – A17+ | `miui-services.jar` | Mở khóa `IS_INTERNATIONAL_BUILD` trên ROM nội địa Trung Quốc + tắt `PolicyManager.CN_MODEL` (Greeze) |
| **Disable Secure Flag** | A12 – A17+ | `services.jar`, `miui-services.jar` | Cho phép chụp ảnh / quay màn hình trong ứng dụng chặn bảo mật |
| **Add Gboard Support** | A12 – A17+ | `miui-services.jar`, `miui-framework.jar` | Thay thế bàn phím Baidu mặc định trên ROM CN bằng Gboard |
| **FakeGApps (microG)** | A12 – A17+ | `services.jar` | Patch chữ ký riêng cho người dùng microG (tùy chọn bật thủ công) |

## Cách sử dụng

### 1. Chạy qua GitHub Actions (Khuyên dùng — không cần cài đặt)
1. Vào tab **Actions** → chọn **XiaomiOS Universal Framework Patcher (MIUI / HyperOS A12+)** → **Run workflow**.
2. Chọn `android_version` (`12` .. `17`), nhập `device_codename`, `rom_version` và link tải các file `.jar` (hỗ trợ link trực tiếp hoặc Google Drive).
3. Tích chọn các tính năng cần dùng → chờ build xong và tải file `XiaomiOS-FrameworkPatcher-*.zip` tại **Releases** hoặc **Artifacts**.

### 2. Chạy dòng lệnh (Linux / WSL / macOS)
```bash
# Đặt framework.jar, services.jar, miui-services.jar vào thư mục work/
./patcher.sh \
  --android 16 \
  --device munch \
  --version OS3.0.1 \
  --work-dir ./work \
  --disable-signature-verification \
  --kaorios-2064 \
  --kaorios-apk-variant miuix \
  --cn-notification-fix \
  --disable-secure-flag
```

Xem đầy đủ tùy chọn bằng `./patcher.sh --help`.

## An toàn chống Bootloop
- Tự động giữ nguyên byte-exact các tệp `res/*.mime.types` sau `apktool b` (tránh crash `MediaProvider` trên HyperOS/A15+).
- Tự động xử lý `invoke-custom` trên Android 15 (API 35) và kiểm chứng `kaorios-patcher verify` cho Kaorios 2.0.6.4.
- Module `customize.sh` tự kiểm tra JAR rỗng, tự chọn `libkaoripif.so` theo 4 ABI (`arm64-v8a`, `armeabi-v7a`, `x86_64`, `x86`), đặt SELinux context chuẩn và dọn sạch ART/dalvik-cache.
- `post-fs-data.sh` giữ no-op để tránh bootloop sớm trên HyperOS/MIUI/Oplus; `service.sh` chỉ chạy sau `sys.boot_completed=1`.

## Tham khảo & Ghi nhận
- [hzzmonetvn/Kaorios-Toolbox](https://github.com/hzzmonetvn/Kaorios-Toolbox) & [Manual Patch Guide (2.0.6.4+)](https://github.com/hzzmonetvn/Kaorios-Toolbox/blob/main/docs/guide/manual.md)
- [hzzmonetvn/Kaorios-Patcher](https://github.com/hzzmonetvn/Kaorios-Patcher)
- [FrameworksForge/FrameworkPatcher](https://github.com/FrameworksForge/FrameworkPatcher)
