#!/usr/bin/env bash
# يشتغل جوه المحاكي: يثبت الموقّع بالقديم، ثم الموقّع بالجديد + lineage، ثم ضابط بدون lineage
set +e
PKG=com.example.lineagetest

echo "=== 1) الموقّع بالمفتاح القديم ==="
adb install -r out/old.apk > /tmp/a.txt 2>&1; echo "OLD_RC=$?"; cat /tmp/a.txt
adb shell dumpsys package $PKG | grep -E 'versionCode|versionName' | head -2

echo "=== 2) الموقّع بالجديد + lineage (المفروض يعدّي) ==="
adb install -r out/rotated.apk > /tmp/b.txt 2>&1; echo "ROTATED_RC=$?"; cat /tmp/b.txt
adb shell dumpsys package $PKG | grep -E 'versionCode|versionName' | head -2

echo "=== 3) ضابط: الموقّع بالجديد بدون lineage (المفروض يترفض) ==="
adb uninstall $PKG >/dev/null 2>&1
adb install -r out/old.apk > /tmp/c.txt 2>&1; echo "OLD2_RC=$?"
adb install -r out/plain-new.apk > /tmp/d.txt 2>&1; echo "PLAIN_RC=$?"; cat /tmp/d.txt

echo "=== النتيجة ==="
adb shell pm list packages | grep lineagetest
exit 0
