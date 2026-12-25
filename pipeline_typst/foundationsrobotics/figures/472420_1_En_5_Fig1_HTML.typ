#import "@preview/cetz:0.5.3": draw
// 图 5.1  「重新发明轮子」科研循环漫画（原图 1063×1386）
// 语义：浅蓝横纹圆角底板上，一条粗大的环形箭头串联 8 个场景与说明文字：
//       How Robotics Research Keeps... Re-Inventing the Wheel。
#import "_kit.typ": *

#fig(1063, 1386, wcm: 12.0, h => {
  let (P, rect, ellipse, circle, ln, pl, arc, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.arc, h.txt, h.curve)
  let bg = rgb("#cfe0e5")
  let stripe = rgb("#bcd3da")
  let navy = rgb("#1e3f66")
  let skin = rgb("#a9c6d6")
  let blue = rgb("#5f86a2")
  let blue-l = rgb("#8fb2c7")
  let dark = rgb("#2c4a63")

  // 圆角底板
  rect(4, 4, 1059, 1382, fill: bg, stroke: st(rgb("#8fb0ba"), 2pt), radius: 38pt)
  // 横条纹
  for i in range(0, 46) {
    rect(10, 18 + i * 30, 1052, 24 + i * 30, fill: stripe, stroke: none)
  }

  // 环形大箭头（浅蓝粗带）
  let ring = (
    (170, 380), (240, 250), (400, 170), (580, 150), (760, 180), (900, 280),
    (960, 430), (980, 620), (940, 820), (820, 990), (640, 1090), (450, 1080),
    (300, 980), (220, 800), (180, 600),
  )
  // 用粗折线近似环形箭头
  for i in range(0, ring.len() - 1) {
    let a = ring.at(i)
    let b = ring.at(i + 1)
    ln(a, b, stroke: st(rgb("#b6d0d9"), 52pt))
  }
  // 箭头头部（左上拐弯处）
  pl(((100, 270), (190, 200), (250, 320), (190, 300)), fill: rgb("#b6d0d9"), stroke: none, close: true)
  txt(240, 268, [首先，有人], size: 6.8pt, fill: navy, font: "Comic Sans MS", angle: -14deg)
  txt(240, 290, [发表成果……], size: 6.8pt, fill: navy, font: "Comic Sans MS", angle: -14deg)

  // ---------- 标题 ----------
  txt(232, 44, [机器人学], size: 7.3pt, fill: navy, anchor: "center", font: "Comic Sans MS", angle: -4deg)
  txt(232, 68, [研究如何不断……], size: 7.3pt, fill: navy, anchor: "center", font: "Comic Sans MS", angle: -2deg)
  // 白色描边感的粗标题（重复叠一层白再叠深蓝）
  let title1 = text(size: 34pt, fill: navy, font: "Comic Sans MS", weight: "bold", [重新发明])
  let title2 = text(size: 34pt, fill: navy, font: "Comic Sans MS", weight: "bold", [轮子])
  draw.content(P(530, 130), anchor: "center", rotate(-4deg, reflow: true, title1))
  draw.content(P(560, 198), anchor: "center", rotate(-4deg, reflow: true, title2))

  // ---------- 场景 1：毕业生扔论文（左上） ----------
  // 学士帽 + 长袍小人
  pl(((150, 366), (210, 336), (250, 372), (216, 420), (160, 406)), fill: blue, stroke: st(dark, 2pt), close: true)
  circle(190, 320, 26, fill: skin, stroke: st(dark, 2pt))
  pl(((160, 300), (190, 282), (222, 300), (190, 310)), fill: dark, stroke: none, close: true)
  // 抛出的纸片
  for (x, y, ang) in ((300, 300, 12deg), (320, 360, -10deg), (340, 392, 18deg)) {
    rect(x, y, x + 42, y + 28, fill: rgb("#e8f0f2"), stroke: st(dark, 1.6pt), radius: 2pt)
  }
  ln((210, 340), (296, 312), stroke: st(dark, 3pt))
  txt(190, 480, [……然后他们编写], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(190, 504, [勉强能运行的代码], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(190, 528, [却足以让他们], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(190, 552, [发表论文……], size: 7.5pt, fill: navy, font: "Comic Sans MS")

  // ---------- 场景 2：论文 + 概念机器人（中上） ----------
  // 论文纸（倾斜）
  pl(((450, 280), (560, 260), (600, 388), (484, 408)), fill: rgb("#eef3f4"), stroke: st(dark, 1.8pt), close: true)
  for i in range(0, 5) {
    ln((468, 296 + i * 18), (566, 278 + i * 18), stroke: st(rgb("#7f98a8"), 1.4pt))
  }
  // 小机器人（带轮）
  pl(((530, 318), (600, 300), (628, 336), (612, 380), (540, 388), (512, 352)), fill: blue, stroke: st(dark, 2pt), close: true)
  circle(548, 386, 22, fill: dark, stroke: st(dark, 2pt))
  circle(604, 380, 20, fill: dark, stroke: st(dark, 2pt))
  circle(548, 386, 9, fill: blue-l, stroke: none)
  circle(604, 380, 8, fill: blue-l, stroke: none)
  pl(((550, 312), (578, 270), (598, 296), (580, 320)), fill: skin, stroke: st(dark, 1.8pt), close: true)
  ln((626, 330), (650, 320), stroke: st(dark, 2pt))
  ln((626, 342), (652, 350), stroke: st(dark, 2pt))
  // 运动线
  ln((646, 286), (676, 266), stroke: st(dark, 1.6pt))
  ln((658, 306), (690, 300), stroke: st(dark, 1.6pt))
  txt(550, 452, [……一篇配有], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(550, 476, [概念验证], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(550, 500, [机器人的论文。], size: 7.5pt, fill: navy, font: "Comic Sans MS")

  // ---------- 场景 3：两位研究人员（右上） ----------
  // 左人
  circle(760, 318, 28, fill: skin, stroke: st(dark, 2pt))
  pl(((736, 300), (744, 282), (772, 280), (788, 304), (770, 294), (752, 292)), fill: dark, stroke: none, close: true)
  pl(((712, 420), (730, 350), (784, 350), (804, 420)), fill: blue-l, stroke: st(dark, 2pt), close: true)
  // 右人（白胡子、拿论文）
  circle(916, 306, 30, fill: skin, stroke: st(dark, 2pt))
  ellipse(916, 322, 28, 20, fill: rgb("#e9eef0"), stroke: st(dark, 1.6pt))
  pl(((890, 368), (942, 360), (962, 432), (906, 444)), fill: blue, stroke: st(dark, 2pt), close: true)
  // 手中的纸
  pl(((842, 340), (910, 330), (924, 376), (860, 392)), fill: rgb("#eef3f4"), stroke: st(dark, 1.8pt), close: true)
  for i in range(0, 3) {
    ln((858, 350 + i * 10), (906, 342 + i * 10), stroke: st(rgb("#7f98a8"), 1.2pt))
  }
  txt(850, 520, [这促使], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(850, 544, [另一个实验室尝试], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(850, 568, [在此基础上继续], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(850, 592, [推进这项成果……], size: 7.5pt, fill: navy, font: "Comic Sans MS")

  // ---------- 场景 4：抓头困惑（右中） ----------
  circle(800, 700, 30, fill: skin, stroke: st(dark, 2pt))
  pl(((774, 682), (782, 660), (816, 660), (830, 686), (812, 674), (790, 674)), fill: dark, stroke: none, close: true)
  pl(((760, 790), (770, 726), (826, 724), (844, 792)), fill: blue-l, stroke: st(dark, 2pt), close: true)
  // 手抱头
  ln((770, 740), (776, 686), stroke: st(dark, 3pt))
  // 手里的纸
  pl(((830, 706), (900, 700), (908, 770), (838, 776)), fill: rgb("#eef3f4"), stroke: st(dark, 1.8pt), close: true)
  for i in range(0, 4) {
    ln((846, 718 + i * 12), (896, 714 + i * 12), stroke: st(rgb("#7f98a8"), 1.2pt))
  }
  txt(748, 672, [¿], size: 10pt, fill: navy, font: "Comic Sans MS")
  txt(880, 660, [?], size: 10pt, fill: navy, font: "Comic Sans MS")
  txt(820, 860, [……但他们无法], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(820, 884, [获得任何细节], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(820, 908, [关于所用的软件], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(820, 932, [来实现它], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(820, 956, [工作……], size: 7.5pt, fill: navy, font: "Comic Sans MS")

  // ---------- 场景 5：熬夜写代码（左下） ----------
  // 屏幕与小人
  rect(160, 1000, 320, 1128, fill: rgb("#dfe9ec"), stroke: st(dark, 2pt), radius: 4pt)
  txt(240, 1016, [01011010], size: 8pt, fill: navy, font: "Courier New")
  txt(240, 1034, [11010011], size: 8pt, fill: navy, font: "Courier New")
  txt(240, 1052, [01001010], size: 8pt, fill: navy, font: "Courier New")
  txt(240, 1070, [11010110], size: 8pt, fill: navy, font: "Courier New")
  circle(196, 1010, 28, fill: skin, stroke: st(dark, 2pt))
  pl(((170, 996), (178, 974), (214, 976), (228, 1000), (210, 988), (188, 988)), fill: dark, stroke: none, close: true)
  // 咖啡杯
  rect(112, 1052, 154, 1112, fill: rgb("#f2f5f6"), stroke: st(dark, 2pt), radius: 4pt)
  ellipse(133, 1052, 21, 7, fill: rgb("#f2f5f6"), stroke: st(dark, 1.6pt))
  // 背景代码字符
  for i in range(0, 20) {
    circle(80 + calc.rem(i * 53, 130), 970 + calc.rem(i * 47, 120), 4, fill: blue, stroke: none)
  }
  txt(210, 1220, [……于是无数], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(210, 1244, [不眠之夜], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(210, 1268, [都花在], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(210, 1292, [从零编写代码], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(210, 1316, [上。], size: 7.5pt, fill: navy, font: "Comic Sans MS")

  // ---------- 场景 6：提出新 API（中下） ----------
  circle(566, 1030, 30, fill: skin, stroke: st(dark, 2pt))
  pl(((540, 1012), (548, 990), (582, 990), (598, 1014), (578, 1002), (556, 1002)), fill: dark, stroke: none, close: true)
  pl(((520, 1140), (532, 1060), (590, 1058), (612, 1136)), fill: blue, stroke: st(dark, 2pt), close: true)
  // 举起的食指
  ln((540, 1070), (480, 1010), stroke: st(dark, 5pt))
  ln((480, 1010), (474, 978), stroke: st(dark, 5pt))
  // 手中键盘
  pl(((520, 1116), (600, 1104), (618, 1130), (534, 1144)), fill: rgb("#dfe9ec"), stroke: st(dark, 1.8pt), close: true)
  txt(560, 1220, [于是，一个宏大的], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(560, 1244, [计划形成了], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(560, 1268, [要编写一个新的], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(560, 1292, [软件 API……], size: 7.5pt, fill: navy, font: "Comic Sans MS")

  // ---------- 场景 7：一团乱麻（右下） ----------
  circle(920, 1030, 30, fill: skin, stroke: st(dark, 2pt))
  pl(((894, 1012), (902, 990), (936, 990), (950, 1014), (930, 1002), (910, 1002)), fill: dark, stroke: none, close: true)
  pl(((880, 1140), (894, 1060), (950, 1058), (972, 1136)), fill: blue-l, stroke: st(dark, 2pt), close: true)
  // 乱线团
  for i in range(0, 5) {
    curve(((990, 1040 + i * 12), (1030, 1020 + i * 20), (1060, 1060 + i * 18), (1010, 1080 + i * 16)),
            stroke: st(navy, 1.6pt))
  }
  // 显示器
  rect(1000, 1040, 1054, 1110, fill: rgb("#dfe9ec"), stroke: st(dark, 2pt), radius: 3pt)
  rect(1014, 1110, 1040, 1142, fill: rgb("#dfe9ec"), stroke: st(dark, 2pt))
  txt(982, 1010, [糟糕！], size: 9pt, fill: navy, font: "Comic Sans MS")
  txt(900, 1200, [……而之前], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(900, 1224, [实验室成员使用的], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(900, 1248, [代码], size: 7.5pt, fill: navy, font: "Comic Sans MS")
  txt(900, 1272, [全都一团糟。], size: 7.5pt, fill: navy, font: "Comic Sans MS")
})
