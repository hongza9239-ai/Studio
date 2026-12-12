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

# ---- ล็อกให้ build เซ็นด้วยคีย์ถาวรใน signing/ เท่านั้น (ไม่พึ่งคีย์สุ่มของเครื่อง build) ----
KS="$PWD/signing/debug.keystore"
[ -f "$KS" ] || { echo "::error::ไม่พบ signing/debug.keystore"; exit 1; }
if ! grep -q "studioSigning" android/app/build.gradle; then
cat >> android/app/build.gradle <<'GRADLE'

// studioSigning: เซ็นทุกรุ่นด้วยคีย์ถาวรตัวเดียวกัน
android {
    signingConfigs {
        studio {
            storeFile file("${rootProject.projectDir}/../signing/debug.keystore")
            storePassword "android"
            keyAlias "androiddebugkey"
            keyPassword "android"
        }
    }
    buildTypes {
        debug { signingConfig signingConfigs.studio }
        release { signingConfig signingConfigs.studio }
    }
}
GRADLE
fi
# แสดงลายนิ้วมือของคีย์ในล็อก (ต้องเป็นค่าเดียวกันทุกรอบ)
FP=$(keytool -list -v -keystore "$KS" -storepass android 2>/dev/null | grep 'SHA256:' | head -1 | sed 's/^ *//')
echo "Signing key $FP"
[ -n "${GITHUB_STEP_SUMMARY:-}" ] && echo "### Signing key
\`$FP\`" >> "$GITHUB_STEP_SUMMARY" || true

