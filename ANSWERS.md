# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: กฤษฏิ์ธกาล สวัสดิภาพ
รหัสนักศึกษา: 67125518
ค่าของฉัน (จาก lib/config.dart): minTitle = 5 · maxPages = 400

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (ไฟล์:บรรทัด): `lib/validators.dart:5-12`

```dart
String? validateTitle(String? v) {
  final title = v?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```

- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 หลัง trim) คือ `"abcd"` (4 ตัว) ข้อความ error ที่ขึ้น: “ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร” → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle มีช่องว่างหน้า/หลัง) คือ `"  abcde  "` (หลัง trim เหลือ 5 ตัว validator คืน null)
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: เพราะบรรทัด 6 เรียก `trim()` ตัดช่องว่างหัวท้ายออกก่อน แล้วจึงนับความยาว ช่องว่างจึงไม่ถูกนับเป็นตัวอักษรของชื่อ และตอนบันทึกที่ `lib/screens/add_screen.dart:28` ก็ใช้ชื่อที่ trim แล้วเหมือนกัน

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:34` `setState(() => book.finished = true);`
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม: กด “อ่านจบแล้ว” แล้วกลับมา Home จอยังเหมือนเดิม ชื่อไม่ถูกขีดฆ่า ไอคอนยังเป็นรูปหนังสือ และตัวนับยังเป็น “อ่านจบ 0/3 เล่ม” เพราะค่า `finished` เปลี่ยนเป็น true แล้วก็จริง แต่ไม่มีใครบอก Flutter ว่า State เปลี่ยน `build()` ของ Home จึงไม่ถูกเรียกใหม่ (ถ้ามีอย่างอื่นทำให้ Home build ใหม่ เช่น เพิ่มหนังสืออีกเล่ม ค่าที่เปลี่ยนไว้จะโผล่ตอนนั้น)
- (ใส่ setState กลับคืนก่อนส่ง) ใส่กลับแล้ว

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:19-26`

```dart
Future<void> _openAdd() async {
  final book = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || book == null) return; // null = pressed Back
  setState(() => _books.add(book));
}
```

- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ได้ `null` เพราะปิดหน้าโดยไม่ได้ส่งค่า บรรทัด `lib/screens/home_screen.dart:24` เจอ `book == null` แล้ว `return` จึงไม่มีอะไรถูกเพิ่ม
- ทำไมต้องตรวจ mounted หลัง await: ระหว่างที่รอ `await` อยู่ State ของ Home อาจถูกถอดออกจากจอไปแล้ว ถ้าเรียก `setState` ตอนนั้นจะ error จึงเช็ก `mounted` ก่อนว่า State ยังอยู่

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่ง object `Book` ของแถวที่แตะ ผ่าน constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:31`
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่ง `true` ด้วย `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:23` (ถ้ากด Back จะได้ `null`)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: อยู่ใน State ของ Home `_books` ที่ `lib/screens/home_screen.dart:17` ไม่เก็บใน AddScreen เพราะ AddScreen ถูกทิ้งทุกครั้งที่ pop ข้อมูลจะหายไปด้วย และ Home เป็นหน้าที่ต้องแสดงรายการ
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): `lib/screens/add_screen.dart:21-22` ใน `dispose()`

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร (เช่น docs.flutter.dev, โค้ด Lab L4, ChatGPT, Copilot) และใช้ทำส่วนไหน: ใช้ Claude (Claude Code) เขียนโค้ด P1–P6, เขียนและอธิบายคำตอบ A1–A4, รันเทสต์, ทดลองลบ setState และถ่ายภาพ s1–s4 จากแอปที่รันบน Chrome
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: ตรวจคำตอบ
