# Lab L3 answers

Name: [ใส่ชื่อ-นามสกุล]  
Student ID: [ใส่รหัสนักศึกษา]  
Repo link: https://github.com/fixeqq/lab01_profile/tree/Lab03/lab03_register

## Q1 · Requirement → code

เลือก AC5: Year ต้องอยู่ระหว่าง 1 ถึง 8 ใน `lib/validators.dart` ฟังก์ชัน `validateYear` แปลงค่าด้วย `int.tryParse` แล้วคืน `Must be 1–8` เมื่อ `year < 1 || year > 8` ทดสอบด้วย `AC5: 0 and 9 are rejected, 1 and 8 are OK` ถ้ากำหนดให้ Student ID ต้องยาว 8 หลักพอดี ให้แก้เงื่อนไขความยาวใน `validateStudentId` เป็น `text.length != 8`.

## Q2 · Event flow

กด Register แล้ว `_register()` เรียก `validate()` ก่อน ถ้าช่องใดไม่ผ่าน ฟอร์มแสดง error และหยุดทำงาน ถ้าผ่าน โค้ด trim ชื่อกับรหัส เพิ่ม `_count` ใน `setState`, แสดง SnackBar แล้วล้างช่องกรอก `setState` สั่ง Flutter วาดตัวนับใหม่ ส่วน SnackBar เป็นการแสดงข้อความผ่าน `ScaffoldMessenger` จึงไม่ต้องแก้ state.

## Q3 · Check order and boundaries

ตรวจ Student ID ตามลำดับนี้: ว่างก่อนเพื่อแสดง `Required`; ตรวจตัวเลขเพื่อให้ค่าที่มีตัวอักษรแสดง `Digits only`; จากนั้นจึงตรวจความยาว 7–10 หลัก

ทดสอบ Year ที่ 0 และ 1 (ต่ำกว่าขอบกับขอบล่าง) รวมถึง 8 และ 9 (ขอบบนกับเกินขอบ) ส่วน Student ID ทดสอบ 6 กับ 7 หลัก และ 10 กับ 11 หลัก เพื่อครอบคลุมค่าต่ำกว่าขอบและค่าที่ขอบทั้งสองด้าน นอกจากนี้ `66a2345` ใช้ตรวจว่าระบบแจ้งตัวอักษรก่อนตรวจความยาว.

## ผลทดสอบ AC1–AC6

รัน `flutter test` แล้วได้ `All tests passed!` ตารางนี้สรุปผลจากชุดทดสอบ:

| AC | Input/action | Expected | Actual |
|---|---|---|---|
| AC1 | เว้นทุกช่องแล้วกด Register | `Required` 4 ช่อง, ไม่มี SnackBar, count 0 | ผ่าน |
| AC2 | Name เป็น `  Nok  ` และช่องอื่นถูกต้อง | SnackBar `Registered: Nok (6612345)` | ผ่าน |
| AC3 | ID เป็น `66a2345` แล้ว `661234` | `Digits only` แล้ว `Must be 7–10 digits` | ผ่าน |
| AC4 | Email เป็น `nok@mail` | `Invalid email` | ผ่าน |
| AC5 | Year เป็น 0, 9, 1 และ 8 | 0/9 ไม่ผ่าน; 1/8 ผ่าน | ผ่าน |
| AC6 | กรอกทุกช่องถูกต้องแล้วกด Register | แสดง SnackBar, ล้างช่อง, count 1 | ผ่าน |

## การใช้ AI

ใช้ AI ช่วยอธิบายโจทย์และช่วยเขียน validator กับฟอร์ม จากนั้นรัน `flutter test` ซึ่งผ่านครบทุก test.
