# Xteink X4 Pro App Template (XTOS Licorice API 2.0)

โปรเจกต์ต้นแบบสำหรับพัฒนาแอปเสริม (`.xtapp`) บนเครื่องอ่านอีบุ๊ก **Xteink X4 Pro**  
เริ่มต้นจากโปรเจกต์แรก: **Square Calculator (`x²`)**

## โครงสร้างไฟล์สำคัญ
* `app/manifest.json` — ตั้งค่าข้อมูลแอป (`app_id`, `display_name`, `version`, `api: "2.0"`)
* `app/index.lua` — โค้ดหลักภาษา Lua (วางระบบ Touch API 2.0 สมบูรณ์แล้ว)
* `app/icon.png` — ไอคอนแอปขนาด `64x64 px`
* `build.py` — สคริปต์รวมไฟล์และสร้าง `.xtapp` ไว้ในโฟลเดอร์ `dist/`

## วิธี Build แอปใหม่
1. แก้ไขโค้ดใน `app/index.lua` และเปลี่ยนชื่อ/ไอดีใน `app/manifest.json`
2. เปิด Terminal แล้วรันคำสั่ง:
   ```bash
   python3 build.py
   ```
3. ดาวน์โหลดไฟล์ `.xtapp` จากโฟลเดอร์ `dist/` ไปติดตั้งบนเครื่อง

## กฎเหล็ก Pointer Event (XTOS Licorice API 2.0)
1. **แยกประเภท Event:** เช็ก `event.type == "pointer"` ก่อนเสมอ เพื่อไม่ให้ไปดักจับปุ่มกดจริงของเครื่อง
2. **คืนสิทธิ์ให้ปุ่ม Home:** ในจังหวะ `event.phase == "down"` และ `"move"` ให้ `return active_button ~= nil` (ถ้าไม่ได้แตะโดนปุ่มในแอป ให้ส่ง `false` คืนให้ระบบทันที)
3. **ป้องกันการกดเบิ้ล:** ประมวลผลคำสั่งเฉพาะจังหวะ `event.phase == "up"` เมื่อตำแหน่งปล่อยนิ้วตรงกับปุ่มที่กดลง (`released == pressed`)
4. **อัปเดตหน้าจอ E-Ink:** เรียกใช้ `ctx:invalidate()` เฉพาะเมื่อมีการเปลี่ยนแปลงข้อมูลบนหน้าจอ
