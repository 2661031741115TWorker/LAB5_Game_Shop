import '../models/game_model.dart';

// รายการเกมทั้งหมดที่จะมีในร้าน (เวอร์ชันเกมกระดานและเกมไพ่)
const List<Game> DUMMY_GAMES = [
  Game(
    id: 'g1',
    name: 'ชุดหมากรุกไม้คลาสสิก',
    description: 'ชุดหมากรุกสากลทำจากไม้คุณภาพดี พร้อมตัวหมากแกะสลักสวยงาม เหมาะสำหรับทุกวัย',
    price: 890.00,
    imagePath: 'assets/images/game1.png', // รูปหมากรุก
  ),
  Game(
    id: 'g2',
    name: 'ไพ่โป๊กเกอร์พรีเมียม',
    description: 'สำรับไพ่โป๊กเกอร์เคลือบพลาสติกอย่างดี ทนทาน กันน้ำ เหมาะสำหรับการเล่นกับเพื่อนและครอบครัว',
    price: 350.00,
    imagePath: 'assets/images/game2.png', // รูปไพ่
  ),
  Game(
    id: 'g3',
    name: 'เกมเศรษฐี (Monopoly)',
    description: 'เกมกระดานสุดคลาสสิกที่ให้คุณซื้อขายอสังหาริมทรัพย์และสร้างอาณาจักร สนุกได้ทั้งครอบครัว',
    price: 1250.00,
    imagePath: 'assets/images/game3.png', // รูปเกมเศรษฐี
  ),
  Game(
    id: 'g4',
    name: 'เกมไพ่ UNO (Classic)',
    description: 'เกมไพ่สุดฮิตตลอดกาลที่เล่นได้ทุกเพศทุกวัย ใครทิ้งไพ่หมดมือก่อนเป็นผู้ชนะ!',
    price: 250.00,
    imagePath: 'assets/images/game4.png', // รูปเกม UNO Classic
  ),
];