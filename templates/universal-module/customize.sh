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

# Guard: reject empty/corrupted framework JARs before mounting
JAR_COUNT=0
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

if [ "$JAR_COUNT" -eq 0 ]; then
  fail_install "❌ ERROR: No patched framework JARs found in module."
fi
ui_print "✓ Verified $JAR_COUNT patched framework JAR(s)"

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
  "$MODPATH/system/system_ext/priv-app"; do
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
