#!/system/bin/sh
SKIPUNZIP=0

if ! command -v ui_print >/dev/null 2>&1; then
  ui_print() { echo "$1"; }
fi

fail_install() {
  [ -n "$1" ] && ui_print "$1"
  if command -v abort >/dev/null 2>&1; then
    abort
  fi
  exit 1
}

ui_print " "
ui_print "========================================="
ui_print "  XiaomiOS Framework Patcher (MIUI/HyperOS A12+)"
ui_print "========================================="

# Guard: reject empty/corrupted framework JARs or patched SystemUI APKs before mounting
JAR_COUNT=0
APK_COUNT=0
for dir in "$MODPATH/system/framework" "$MODPATH/system/system_ext/framework"; do
  [ -d "$dir" ] || continue
  for jar in "$dir"/*.jar; do
    [ -f "$jar" ] || continue
    sz=$(stat -c %s "$jar" 2>/dev/null || wc -c < "$jar" 2>/dev/null || echo 0)
    if [ -z "$sz" ] || [ "$sz" -eq 0 ]; then
      fail_install "❌ ERROR: $(basename "$jar") is 0 bytes! Aborting to prevent bootloop."
    fi
    JAR_COUNT=$((JAR_COUNT + 1))
  done
done

for apk in \
  "$MODPATH/system/system_ext/priv-app/MiuiSystemUI/MiuiSystemUI.apk" \
  "$MODPATH/system/system_ext/priv-app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk" \
  "$MODPATH/system/product/priv-app/LunarisDolby/LunarisDolby.apk"; do
  [ -f "$apk" ] || continue
  sz=$(stat -c %s "$apk" 2>/dev/null || wc -c < "$apk" 2>/dev/null || echo 0)
  if [ -z "$sz" ] || [ "$sz" -eq 0 ]; then
    fail_install "❌ ERROR: $(basename "$apk") is 0 bytes! Aborting to prevent bootloop."
  fi
  APK_COUNT=$((APK_COUNT + 1))
done

FPS_COUNT=0
for df in "$MODPATH/system/product/etc/device_features"/*.xml "$MODPATH/system/vendor/etc/device_features"/*.xml; do
  [ -f "$df" ] || continue
  FPS_COUNT=$((FPS_COUNT + 1))
done

if [ "$JAR_COUNT" -eq 0 ] && [ "$APK_COUNT" -eq 0 ] && [ "$FPS_COUNT" -eq 0 ]; then
  fail_install "❌ ERROR: No patched framework JARs, SystemUI/Dolby APKs, or device_features XML found in module."
fi
ui_print "✓ Verified $JAR_COUNT patched JAR(s), $APK_COUNT APK(s), $FPS_COUNT device_features XML(s)"

# Auto-match real MiuiSystemUIPlugin partition & directory casing on target device
PLUGIN_SRC="$MODPATH/system/system_ext/priv-app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk"
if [ -f "$PLUGIN_SRC" ]; then
  for _cand in \
    /system_ext/priv-app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk \
    /system_ext/priv-app/MIUISystemUIPlugin/MIUISystemUIPlugin.apk \
    /system_ext/app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk \
    /system_ext/app/MIUISystemUIPlugin/MIUISystemUIPlugin.apk \
    /product/priv-app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk \
    /product/priv-app/MIUISystemUIPlugin/MIUISystemUIPlugin.apk \
    /product/app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk \
    /product/app/MIUISystemUIPlugin/MIUISystemUIPlugin.apk \
    /system/priv-app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk \
    /system/priv-app/MIUISystemUIPlugin/MIUISystemUIPlugin.apk \
    /system/app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk \
    /system/app/MIUISystemUIPlugin/MIUISystemUIPlugin.apk; do
    if [ -f "$_cand" ]; then
      _rel="${_cand#/system}"
      _dst="$MODPATH/system${_rel}"
      if [ "$_dst" != "$PLUGIN_SRC" ]; then
        mkdir -p "$(dirname "$_dst")"
        mv -f "$PLUGIN_SRC" "$_dst"
        rmdir "$MODPATH/system/system_ext/priv-app/MiuiSystemUIPlugin" 2>/dev/null || true
      fi
      ui_print "✓ Matched MiuiSystemUIPlugin mount path: $_cand"
      break
    fi
  done
fi

# 4-ABI libkaoripif.so selection (arm64, arm, x86_64, x86)
TARGET_ARCH="${ARCH:-}"
if [ -z "$TARGET_ARCH" ]; then
  case "$(uname -m 2>/dev/null)" in
    x86_64|amd64) TARGET_ARCH="x64" ;;
    i?86|x86) TARGET_ARCH="x86" ;;
    aarch64|arm64) TARGET_ARCH="arm64" ;;
    arm*) TARGET_ARCH="arm" ;;
  esac
fi

if [ -d "$MODPATH/kaoripif" ] || [ -f "$MODPATH/system/lib64/libkaoripif.so" ] || [ -f "$MODPATH/system/lib/libkaoripif.so" ]; then
  case "$TARGET_ARCH" in
    x64|x86_64)
      if [ -f "$MODPATH/kaoripif/x86_64/libkaoripif.so" ]; then
        mkdir -p "$MODPATH/system/lib64"
        mv -f "$MODPATH/kaoripif/x86_64/libkaoripif.so" "$MODPATH/system/lib64/libkaoripif.so"
      fi
      if [ -f "$MODPATH/kaoripif/x86/libkaoripif.so" ]; then
        mkdir -p "$MODPATH/system/lib"
        mv -f "$MODPATH/kaoripif/x86/libkaoripif.so" "$MODPATH/system/lib/libkaoripif.so"
      fi
      ui_print "✓ Selected x86_64/x86 native PIF libraries"
      ;;
    x86|i?86)
      rm -f "$MODPATH/system/lib64/libkaoripif.so"
      if [ -f "$MODPATH/kaoripif/x86/libkaoripif.so" ]; then
        mkdir -p "$MODPATH/system/lib"
        mv -f "$MODPATH/kaoripif/x86/libkaoripif.so" "$MODPATH/system/lib/libkaoripif.so"
      fi
      ui_print "✓ Selected x86 native PIF library"
      ;;
    arm)
      rm -f "$MODPATH/system/lib64/libkaoripif.so"
      ui_print "✓ Selected armeabi-v7a native PIF library"
      ;;
    *)
      ui_print "✓ Selected arm64-v8a/armeabi-v7a native PIF libraries"
      ;;
  esac
  rm -rf "$MODPATH/kaoripif"
fi

# Set permissions & SELinux contexts
for _dir in \
  "$MODPATH/system/framework" \
  "$MODPATH/system/system_ext/framework" \
  "$MODPATH/system/lib64" \
  "$MODPATH/system/lib" \
  "$MODPATH/system/etc/permissions" \
  "$MODPATH/system/priv-app" \
  "$MODPATH/system/system_ext/priv-app" \
  "$MODPATH/system/system_ext/app" \
  "$MODPATH/system/product/priv-app" \
  "$MODPATH/system/product/app" \
  "$MODPATH/system/product/etc/device_features" \
  "$MODPATH/system/product/etc/permissions" \
  "$MODPATH/system/product/etc/sysconfig" \
  "$MODPATH/system/vendor/etc/device_features"; do
  if [ -d "$_dir" ]; then
    set_perm_recursive "$_dir" 0 0 0755 0644
    chcon -R u:object_r:system_file:s0 "$_dir" 2>/dev/null || true
  fi
done

# Clean stale GMS PIF cache & ART/dalvik framework caches
rm -f /data/data/com.google.android.gms/cache/pif.prop /data/data/com.google.android.gms/pif.prop \
      /data/data/com.google.android.gms/cache/pif.json /data/data/com.google.android.gms/pif.json
rm -rf /data/system/package_cache/*
rm -rf /data/dalvik-cache/arm64/system@framework@* /data/dalvik-cache/arm64/system_ext@framework@*
rm -rf /data/dalvik-cache/arm/system@framework@* /data/dalvik-cache/arm/system_ext@framework@*
rm -rf /data/misc/apexdata/com.android.art/dalvik-cache/arm64/system@framework@* /data/misc/apexdata/com.android.art/dalvik-cache/arm64/system_ext@framework@*
rm -rf /data/misc/apexdata/com.android.art/dalvik-cache/arm/system@framework@* /data/misc/apexdata/com.android.art/dalvik-cache/arm/system_ext@framework@*

ui_print "✓ Installation complete. Please reboot."
