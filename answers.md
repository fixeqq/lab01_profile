# Lab L1 - About me

Name: Taofix yayueri  
Student ID: 67104000  
Repo link: (ใส่ลิงก์ GitHub repo ของตัวเอง)

## Q1 - flutter doctor

ในภาพผล `flutter doctor` ที่มีอยู่ Flutter และ Android toolchain ผ่านแล้ว ส่วน Visual Studio แจ้งว่ายังไม่ได้ติดตั้ง แต่คำเตือนนี้ใช้สำหรับพัฒนาแอป Windows จึงไม่จำเป็นกับงาน Android บน emulator นี้ ถ้าเครื่องแสดงปัญหา Android toolchain เพิ่ม ให้จดปัญหาที่พบจริงและวิธีแก้ที่ใช้จริงไว้ที่นี่

## Q2 - Hot reload and hot restart

หลังแตะ Like 3 ครั้ง ค่าเป็น 3 เมื่อกด `r` (hot reload) ค่าเดิมควรยังเป็น 3 เพราะ Flutter อัปเดตโค้ดและวาดหน้าจอใหม่โดยเก็บ State ที่มีอยู่ไว้ ส่วน `R` (hot restart) เริ่มแอปและสร้าง State ใหม่ ค่า Likes จึงกลับเป็น 0

ผลที่สังเกตจริงบนเครื่อง: (ทดลองแล้วเขียนผลของตัวเองที่นี่)

## Q3 - setState and commit

ต้องเพิ่ม `_likes` ใน `setState` เพื่อแจ้ง Flutter ว่าค่า State เปลี่ยนและควรวาดหน้าจอใหม่ ถ้าเปลี่ยนค่าโดยไม่เรียก `setState` ตัวเลขบนหน้าจออาจไม่อัปเดต

Commit ที่เลือก: (ใส่ข้อความ commit จริง)  
สิ่งที่ commit นี้เปลี่ยน: (อธิบายด้วยคำพูดของตัวเอง)

## Test table

กรอกช่อง Actual หลังทดลองแต่ละกรณีจริง

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | เปิดแอป | AppBar มีรหัส ไอคอน ชื่อ และ Likes: 0 | (กรอกผลจริง) |
| Normal | กด Like หนึ่งครั้ง | Likes: 1 | (กรอกผลจริง) |
| Boundary | กด Like เร็ว ๆ 20 ครั้ง | Likes: 20 และไม่มี error | (กรอกผลจริง) |
| Boundary | หมุน emulator เป็นแนวนอน | เนื้อหายังอยู่กลางจอและไม่ overflow | (กรอกผลจริง) |
| Reload | กด Like 3 ครั้ง แล้วกด `r` จากนั้น `R` | หลัง `r`: 3; หลัง `R`: 0 | (กรอกผลจริง) |
| Failure | ปิด emulator แล้วรัน `flutter run` | Flutter แจ้งว่าไม่มีอุปกรณ์เชื่อมต่อ (บันทึกข้อความจริง) | (กรอกผลจริง) |

## AI use

ใช้ ChatGPT ช่วยอ่านโจทย์ อธิบายขั้นตอน Flutter และร่างโครงหน้า About me/คำอธิบายเบื้องต้น ฉันตรวจและทดลองโค้ดด้วยตัวเอง และจะปรับคำตอบให้ตรงกับผลที่ได้จริงก่อนส่ง
