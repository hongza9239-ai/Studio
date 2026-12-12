# Studio – แอปตัดต่อวิดีโอ

## สร้าง APK ผ่าน GitHub
1. สร้าง repository ใหม่บน GitHub แล้วอัปโหลดไฟล์ทั้งหมดในโฟลเดอร์นี้ (รวมโฟลเดอร์ `.github`)
2. ไปที่แท็บ **Actions** → **Build APK** → รอประมาณ 5-10 นาที
3. เปิดรอบที่รันเสร็จ ดาวน์โหลด **Studio-apk** ในหัวข้อ Artifacts แล้วแตกไฟล์ได้ `Studio.apk`
4. ส่งเข้าโทรศัพท์ เปิดไฟล์ และอนุญาตติดตั้งจากแหล่งที่ไม่รู้จัก

วิดีโอที่ส่งออกจะอยู่ที่ Documents/Studio และมีปุ่มแชร์

แก้ตัวแอปที่ `www/index.html` แล้ว push ใหม่ ระบบจะสร้าง APK ให้อีกครั้ง
(เซ็นด้วยกุญแจ debug ใน `signing/` ติดตั้งทับเวอร์ชันเก่าได้ ถ้าจะขึ้น Play Store ต้องทำกุญแจ release ของตัวเอง)

## iOS
ต้องมี Mac + Xcode: `npm i @capacitor/ios && npx cap add ios && npx cap open ios`

## คีย์เซ็นแอป (ถาวร)
- ไฟล์ `signing/debug.keystore` (alias `androiddebugkey`, รหัสผ่าน `android`) ใช้เซ็นทุกรุ่น หมดอายุปี 2054
- ลายนิ้วมือ SHA-256: `60:D3:41:0C:81:DF:15:1A:BC:98:67:75:4A:9A:3C:94:61:2D:F2:FA:B3:45:2C:6B:E4:4C:6F:BD:A4:53:E7:FC`
- ดูได้ในหน้า Actions > รอบที่รัน > Summary หัวข้อ "Signing key" ต้องเป็นค่านี้ทุกครั้ง
- สำรองไฟล์คีย์ไว้ อย่าให้หาย
