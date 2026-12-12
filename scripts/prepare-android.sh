#!/usr/bin/env bash
# ปรับโปรเจกต์ Android ที่ Capacitor สร้างขึ้น
set -euo pipefail
cp -r android-res/. android/app/src/main/res/
# ใช้ภาพเปิดแอปของเราแทนของเดิม
find android/app/src/main/res -name splash.png -path '*drawable*' -exec cp splash.png {} \;
# เลขเวอร์ชันเพิ่มทุกครั้งที่ build จึงติดตั้งทับของเก่าได้
sed -i "s/versionCode 1$/versionCode ${GITHUB_RUN_NUMBER:-1}/" android/app/build.gradle
sed -i "s/versionName \"1.0\"/versionName \"${VERSION_NAME:-1.0.0}\"/" android/app/build.gradle
# สิทธิ์บันทึกไฟล์สำหรับ Android 10 ลงไป
sed -i 's|<uses-permission android:name="android.permission.INTERNET" />|&\n    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" android:maxSdkVersion="29" />\n    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" android:maxSdkVersion="29" />|' android/app/src/main/AndroidManifest.xml
sed -i 's|<application|<application android:requestLegacyExternalStorage="true"|' android/app/src/main/AndroidManifest.xml
# กุญแจเซ็นชุดเดิมทุกครั้ง
mkdir -p "$HOME/.android"
cp signing/debug.keystore "$HOME/.android/debug.keystore"
