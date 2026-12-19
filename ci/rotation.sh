#!/usr/bin/env bash
# يشتغل جوه المحاكي: يثبت القديمة ثم يحاول التحديث فوقها
set +e
echo "=== 1) تثبيت القديمة ==="
adb install -r old.apk > /tmp/old.txt 2>&1; OLD_RC=$?
cat /tmp/old.txt; echo "OLD_INSTALL_RC=$OLD_RC"
PKG=$(adb shell pm list packages | grep -E 'com\.aladdinadv|com\.nexcall|com\.abdoalaa|com\.fleetcontrol' | head -1 | sed 's/package://' | tr -d '\r')
echo "PKG=$PKG"
adb shell dumpsys package "$PKG" | grep -E 'versionName|versionCode' | head -2

echo "=== 2) محاولة التحديث فوقها ==="
adb install -r new.apk > /tmp/new.txt 2>&1; NEW_RC=$?
cat /tmp/new.txt; echo "NEW_INSTALL_RC=$NEW_RC"
adb shell dumpsys package "$PKG" | grep -E 'versionName|versionCode' | head -2

echo "=== النتيجة ==="
if [ "$OLD_RC" -ne 0 ]; then echo "RESULT=OLD_INSTALL_FAILED"; exit 0; fi
if [ "$NEW_RC" -eq 0 ]; then echo "RESULT=UPDATE_ACCEPTED"; else echo "RESULT=UPDATE_REJECTED"; fi
exit 0
