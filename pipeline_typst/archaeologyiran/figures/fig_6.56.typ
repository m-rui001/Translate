// =====================================================================
// 图 6.56 —— 滚筒印章与印痕纹样图录（a–bb）
// 原图：figures/fig_6.56.jpg（1113×535）
// 说明：共 24 组线描印痕：a 人与牛/龙；b 陶罐列与兽；c 动物与台座；
//       d 山羊与队列；e 螺旋纹；f 二人持棒；g 罐列与人物列；h 筑墙
//       人物与铲；i 罐与面孔；j.i/j.ii 飞鸟；k 坐姿人物与器皿；
//       l 人物、成排杯与案；m 神庙立面与护法兽；n 大型柱廊神庙；
//       o 拜者；p 陈设人物；q 屋与坐者；r 涡纹与兽；s 倾身人物；
//       t 立像；u 兽群长列；v 小山羊；w 复合兽群；x 兽鸟行列；
//       y 奔兽；z 蝎与人物；aa 兽群；bb 小人物与残段。
//       以黑白简笔重绘，各组位置与原图对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1113
#let H = 535
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let thin = (paint: ink, thickness: 0.5pt)
#let med = (paint: ink, thickness: 0.9pt)
#let bold = (paint: ink, thickness: 1.4pt)

#let lab(x, y, s) = draw.content(P(x, y), text(size: 7pt)[#s], anchor: "center")

// 简笔人（圆头+躯干，可举手/行走）
#let person(cx, cy, s: 1, pose: "座", dir: 1) = {
  draw.circle(P(cx, cy - 16 * s), radius: 6 * s * u, fill: white, stroke: med)
  draw.line(P(cx, cy - 10 * s), P(cx, cy + 12 * s), stroke: med)
  if pose == "raise" {
    draw.line(P(cx, cy - 8 * s), P(cx - 10 * s, cy - 20 * s), stroke: med)
    draw.line(P(cx, cy - 8 * s), P(cx + 10 * s, cy - 20 * s), stroke: med)
  } else if pose == "walk" {
    draw.line(P(cx, cy - 8 * s), P(cx - 10 * s * dir, cy), stroke: med)
    draw.line(P(cx, cy - 8 * s), P(cx + 12 * s * dir, cy - 6 * s), stroke: med)
  } else {
    draw.line(P(cx, cy - 8 * s), P(cx - 10 * s, cy + 2 * s), stroke: med)
    draw.line(P(cx, cy - 8 * s), P(cx + 10 * s, cy + 2 * s), stroke: med)
  }
  draw.line(P(cx, cy + 12 * s), P(cx - 7 * s, cy + 28 * s), stroke: med)
  draw.line(P(cx, cy + 12 * s), P(cx + 7 * s, cy + 28 * s), stroke: med)
}

// 简笔有角兽（山羊/牛），cx,cy 身中心
#let beast(cx, cy, s: 1, flip: 1, horns: true, longtail: false) = {
  draw.line(P(cx - 18 * s * flip, cy - 4 * s), P(cx - 4 * s * flip, cy - 12 * s), P(cx + 16 * s * flip, cy - 6 * s),
    P(cx + 22 * s * flip, cy + 4 * s), P(cx + 10 * s * flip, cy + 8 * s), P(cx - 10 * s * flip, cy + 8 * s),
    P(cx - 22 * s * flip, cy + 4 * s), close: true, fill: white, stroke: med)
  for dx in (-14, -6, 6, 14) {
    draw.line(P(cx + dx * s * flip, cy + 8 * s), P(cx + (dx - 3) * s * flip, cy + 24 * s), stroke: med)
  }
  draw.line(P(cx + 20 * s * flip, cy), P(cx + 30 * s * flip, cy - 8 * s), stroke: med)
  if horns {
    draw.line(P(cx + 26 * s * flip, cy - 10 * s), P(cx + 20 * s * flip, cy - 24 * s), stroke: med)
    draw.line(P(cx + 26 * s * flip, cy - 10 * s), P(cx + 32 * s * flip, cy - 24 * s), stroke: med)
  }
  if longtail {
    draw.hobby(P(cx - 20 * s * flip, cy - 4 * s), P(cx - 34 * s * flip, cy - 16 * s),
      P(cx - 30 * s * flip, cy - 34 * s), stroke: med)
  }
  draw.circle(P(cx + 25 * s * flip, cy - 6 * s), radius: 1.2 * s * u, fill: ink, stroke: none)
}

// 简笔鸟
#let bird(cx, cy, s: 1) = {
  draw.line(P(cx - 12 * s, cy), P(cx, cy - 8 * s), P(cx + 12 * s, cy), P(cx, cy + 6 * s), close: true,
    fill: white, stroke: med)
  draw.line(P(cx + 10 * s, cy - 2 * s), P(cx + 20 * s, cy + 3 * s), stroke: med)
  draw.line(P(cx - 3 * s, cy + 6 * s), P(cx - 6 * s, cy + 18 * s), stroke: med)
  draw.line(P(cx + 4 * s, cy + 6 * s), P(cx + 6 * s, cy + 18 * s), stroke: med)
}

// 高杯/罐
#let beaker(cx, cy, w: 14, h: 28) = {
  draw.line(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy - h / 2), P(cx + w * 0.34, cy + h / 2),
    P(cx - w * 0.34, cy + h / 2), close: true, fill: white, stroke: med)
}
// 螺旋
#let spiral(cx, cy, r0: 4, rmax: 26, turns: 2.2) = {
  let pts = ()
  for k in range(70) {
    let a = k * turns * 360deg / 70
    let r = r0 + (rmax - r0) * k / 70
    pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: 1.3pt))
}
// 长方形神庙立面
#let temple(x0, y0, x1, y1, cols: 4) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: med)
  // 城齿顶
  for k in range(int((x1 - x0) / 14)) {
    draw.line(P(x0 + k * 14, y0), P(x0 + k * 14, y0 - 7), P(x0 + k * 14 + 8, y0 - 7), P(x0 + k * 14 + 8, y0), stroke: med)
  }
  // 柱列
  for k in range(cols) {
    let x = x0 + (k + 1) * (x1 - x0) / (cols + 1)
    draw.line(P(x, y0 + 8), P(x, y1 - 4), stroke: med)
  }
  draw.line(P(x0 + 4, y0 + 10), P(x1 - 4, y0 + 10), stroke: thin)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 行：a–e =================
  // a：人牵引/制服公牛与龙形兽
  person(40, 52, s: 1.1, pose: "walk", dir: 1)
  beast(85, 50, s: 1.4, flip: 1, horns: true, longtail: true)
  // 缠结的绳/龙形
  draw.hobby(P(60, 22), P(96, 14), P(124, 34), P(120, 64), P(100, 76), stroke: bold)
  beast(112, 58, s: 1.0, flip: -1, horns: false)
  lab(24, 88, "a")

  // b：罐列、人形、平台与兽群
  for k in range(3) { beaker(276 + k * 20, 56, w: 14, h: 26) }
  // 顶层罐/平台
  draw.rect(P(330, 20), P(390, 30), fill: white, stroke: med)
  for k in range(3) { beaker(340 + k * 16, 16, w: 12, h: 14) }
  // 兽群
  beast(360, 52, s: 1.1, flip: 1, horns: true)
  beast(392, 60, s: 1.0, flip: 1, horns: true)
  // 站人
  for k in range(3) { person(420 + k * 16, 56, s: 0.9, pose: "座") }
  // 右侧案/台
  draw.rect(P(452, 44), P(484, 76), fill: white, stroke: med)
  draw.line(P(460, 54), P(476, 54), stroke: thin)
  draw.line(P(460, 66), P(476, 66), stroke: thin)
  lab(300, 86, "b")

  // c：车/台座与兽群、人
  draw.rect(P(506, 40), P(550, 52), fill: white, stroke: med)
  beast(526, 66, s: 1.0, flip: 1, horns: true)
  person(558, 56, s: 0.95, pose: "walk", dir: 1)
  beast(590, 62, s: 1.0, flip: 1, horns: true)
  // 上方横置长条（战车辕/物）
  draw.rect(P(596, 28), P(634, 38), fill: white, stroke: med)
  person(618, 58, s: 0.95, pose: "座")
  lab(545, 88, "c")

  // d：山羊与上排锯齿/兽
  beast(676, 56, s: 1.4, flip: 1, horns: true)
  // 上方锯齿山形/兽列
  let dmt = ()
  for k in range(10) { dmt.push(P(680 + k * 10, 26 + if calc.even(k) { 0 } else { -10 })) }
  draw.line(..dmt, stroke: med)
  // 长角圆头兽
  draw.hobby(P(716, 40), P(746, 26), P(776, 34), P(780, 56), P(762, 68), P(736, 62), stroke: med)
  beast(746, 66, s: 1.2, flip: -1, horns: true)
  // 右侧人
  person(792, 58, s: 1.1, pose: "walk", dir: 1)
  lab(700, 90, "d")

  // e：连续的螺旋/卷角纹（5 个卷涡）
  for k in range(5) {
    spiral(876 + k * 44, 62, r0: 3, rmax: 22, turns: 1.8)
    // 卷涡外的小头/足
    draw.circle(P(876 + k * 44, 34), radius: 5 * u, fill: white, stroke: med)
    draw.line(P(868 + k * 44, 80), P(884 + k * 44, 80), stroke: med)
  }
  lab(908, 90, "e")

  // ================= 第 2 行：f–j.ii =================
  // f：二人持长棒对打/劳作
  person(34, 150, s: 1.3, pose: "walk", dir: 1)
  person(72, 146, s: 1.3, pose: "walk", dir: -1)
  draw.line(P(44, 132), P(30, 112), stroke: bold)
  draw.line(P(40, 146), P(70, 130), stroke: bold)
  draw.line(P(84, 128), P(60, 112), stroke: bold)
  // 下方长凳
  draw.line(P(20, 180), P(88, 176), stroke: med)
  lab(12, 150, "f")

  // g：上方三罐 + 中坐者/案 + 右侧一排立人
  for k in range(3) { beaker(144 + k * 18, 122, w: 14, h: 22) }
  draw.rect(P(136, 154), P(174, 166), fill: white, stroke: med)
  person(160, 162, s: 1.0, pose: "座")
  // 一列立人（6 个）
  for k in range(6) { person(194 + k * 16, 154, s: 0.95, pose: "座") }
  lab(104, 156, "g")

  // h：三组砌砖/石块 + 两人用铲
  // 上下两排石块（长条圆角石块）
  for r in range(3) {
    let x0 = 336
    let y = 122 + r * 20
    draw.line(P(x0, y), P(x0 + 78, y), P(x0 + 78, y + 12), P(x0, y + 12), close: true, fill: white, stroke: med)
    draw.line(P(x0 + 26, y), P(x0 + 26, y + 12), stroke: thin)
    draw.line(P(x0 + 52, y), P(x0 + 52, y + 12), stroke: thin)
    // 右侧端头斜划（剖面）
    for k in range(4) { draw.line(P(x0 + 84 + k * 4, y + 2), P(x0 + 80 + k * 4, y + 10), stroke: thin) }
  }
  // 左侧圆头锤/铲
  draw.line(P(332, 132), P(326, 158), stroke: med)
  draw.line(P(332, 132), P(340, 158), stroke: med)
  // 中：两人持铲
  person(482, 152, s: 1.2, pose: "walk", dir: 1)
  draw.line(P(492, 136), P(514, 120), stroke: med)
  draw.line(P(514, 120), P(522, 132), P(512, 144), close: true, fill: white, stroke: med)
  person(524, 156, s: 1.0, pose: "walk", dir: -1)
  lab(312, 158, "h")

  // i：罐列与面具/面孔、人物
  for k in range(3) { beaker(572 + k * 26, 138, w: 22, h: 32) }
  // 中央大圆罐/面孔
  draw.circle(P(612, 172), radius: 20 * u, fill: white, stroke: med)
  draw.circle(P(604, 168), radius: 2.4 * u, fill: white, stroke: med)
  draw.circle(P(620, 168), radius: 2.4 * u, fill: white, stroke: med)
  draw.line(P(604, 180), P(620, 180), stroke: med)
  // 右：两位坐者
  person(676, 164, s: 1.2, pose: "座", dir: 1)
  person(716, 160, s: 1.3, pose: "walk", dir: -1)
  draw.line(P(694, 170), P(720, 182), stroke: med)
  // 左小浮标/头
  draw.circle(P(556, 168), radius: 7 * u, fill: white, stroke: med)
  lab(478, 158, "i")

  // j.i：飞鸟与弯钩
  bird(836, 130, s: 1.7)
  draw.hobby(P(808, 152), P(850, 160), P(872, 144), stroke: bold)
  lab(816, 146, "j.i")

  // j.ii：两团卷曲兽/鸟（对称）
  draw.circle(P(948, 136), radius: 20 * u, fill: white, stroke: med)
  draw.circle(P(996, 132), radius: 18 * u, fill: white, stroke: med)
  draw.hobby(P(930, 164), P(960, 176), P(1000, 176), P(1020, 160), stroke: bold)
  draw.line(P(950, 176), P(946, 192), stroke: med)
  lab(920, 146, "j.ii")

  // ================= 第 3 行：k–p =================
  // k：坐姿二人与器皿、双容器
  person(50, 252, s: 1.25, pose: "座", dir: 1)
  person(120, 248, s: 1.25, pose: "walk", dir: -1)
  draw.line(P(72, 244), P(102, 244), stroke: med)
  // 中上：碗/网格纹盘
  draw.line(P(84, 214), P(120, 210), P(124, 226), P(88, 230), close: true, fill: white, stroke: med)
  for k in range(4) { draw.line(P(92 + k * 7, 214), P(94 + k * 7, 228), stroke: thin) }
  // 右：两件大瓮
  for k in range(2) {
    let x = 168 + k * 30
    draw.line(P(x - 12, 218), P(x + 12, 216), P(x + 10, 254), P(x, 262), P(x - 10, 254), close: true, fill: white, stroke: med)
    draw.line(P(x - 6, 224), P(x - 6, 250), stroke: thin)
    draw.line(P(x + 6, 224), P(x + 6, 250), stroke: thin)
  }
  lab(64, 276, "k")

  // l：人物、台案与四件浅盘
  person(276, 250, s: 1.25, pose: "walk", dir: 1)
  person(316, 246, s: 1.2, pose: "walk", dir: -1)
  // 上方台案（砖格）
  draw.rect(P(346, 216), P(410, 240), fill: white, stroke: med)
  for k in range(4) { for j in range(2) {
    draw.line(P(352 + k * 14, 220 + j * 10), P(362 + k * 14, 220 + j * 10), stroke: thin)
  } }
  // 浅盘（4 件，两上两下）
  for k in range(2) {
    draw.line(P(346 + k * 34, 254), P(378 + k * 34, 252), P(374 + k * 34, 266), P(352 + k * 34, 268), close: true,
      fill: white, stroke: med)
    draw.line(P(356 + k * 34, 258), P(370 + k * 34, 258), stroke: thin)
  }
  person(430, 252, s: 1.2, pose: "座", dir: 1)
  lab(166, 280, "l")

  // m：神庙立面 + 两侧护法兽/人 + 右侧大罐
  temple(566, 232, 614, 290, cols: 3)
  // 中央门与圆孔
  draw.rect(P(584, 252), P(596, 288), fill: white, stroke: med)
  for k in range(4) { draw.circle(P(590, 244 + k * 0), radius: 2 * u, fill: none, stroke: thin) }
  // 左侧护法兽/立人
  beast(540, 264, s: 1.1, flip: 1, horns: false)
  person(534, 258, s: 1.0, pose: "raise")
  // 右侧一体大罐
  draw.line(P(630, 240), P(650, 238), P(652, 286), P(640, 296), P(628, 286), close: true, fill: white, stroke: med)
  for k in range(3) { draw.line(P(636 + k * 5, 246), P(638 + k * 5, 286), stroke: thin) }
  // 上方小行：网格/点带（建筑顶装饰）
  for k in range(5) { draw.circle(P(570 + k * 10, 224), radius: 2 * u, fill: white, stroke: thin) }
  lab(358, 282, "m")

  // n：大型柱廊神庙 + 右侧二人
  temple(654, 216, 806, 290, cols: 7)
  // 中央门框与门楣
  draw.rect(P(718, 244), P(742, 290), fill: white, stroke: med)
  draw.rect(P(704, 232), P(756, 244), fill: white, stroke: med)
  for k in range(5) { draw.line(P(708 + k * 10, 234), P(708 + k * 10, 242), stroke: thin) }
  // 柱头饰（每柱顶部小圆）
  for k in range(7) { draw.circle(P(674 + k * 21, 222), radius: 3 * u, fill: white, stroke: thin) }
  // 右侧两位行走人物
  person(818, 258, s: 1.3, pose: "walk", dir: -1)
  person(844, 260, s: 1.25, pose: "walk", dir: 1)
  lab(512, 284, "n")

  // o：拜者（一人跪拜/举手）
  person(884, 256, s: 1.4, pose: "raise")
  draw.line(P(900, 262), P(936, 260), stroke: med)
  draw.rect(P(928, 240), P(960, 272), fill: white, stroke: med)
  draw.line(P(936, 248), P(950, 248), stroke: thin)
  draw.line(P(936, 260), P(950, 260), stroke: thin)
  lab(762, 276, "o")

  // p：人于台前陈设（带轮/物）
  person(1022, 252, s: 1.3, pose: "walk", dir: -1)
  draw.rect(P(1040, 242), P(1086, 268), fill: white, stroke: med)
  for k in range(3) { draw.circle(P(1050 + k * 14, 254), radius: 5 * u, fill: white, stroke: med) }
  draw.line(P(1016, 276), P(1090, 274), stroke: med)
  lab(852, 278, "p")

  // ================= 第 4 行：q–w =================
  // q：建筑与坐者/门
  draw.line(P(16, 340), P(64, 336), P(70, 380), P(20, 384), close: true, fill: white, stroke: med)
  for k in range(3) { draw.line(P(26 + k * 12, 340), P(28 + k * 12, 380), stroke: thin) }
  person(84, 372, s: 1.2, pose: "walk", dir: 1)
  lab(40, 396, "q")

  // r：涡纹与伏兽/鸟
  spiral(150, 362, r0: 4, rmax: 24, turns: 2.0)
  draw.hobby(P(178, 376), P(206, 368), P(232, 372), stroke: med)
  beast(212, 376, s: 1.0, flip: 1, horns: false)
  lab(165, 396, "r")

  // s：倾身人（伸臂向左）
  person(306, 356, s: 1.4, pose: "walk", dir: -1)
  draw.line(P(292, 344), P(268, 330), P(258, 340), stroke: med)
  lab(285, 396, "s")

  // t：立像（正面，双臂下垂）
  person(408, 362, s: 1.6, pose: "座")
  draw.line(P(394, 366), P(422, 364), stroke: thin)
  lab(385, 398, "t")

  // u：长列有角兽（带锯齿背饰）
  for k in range(4) {
    beast(486 + k * 42, 366, s: 1.2, flip: 1, horns: true)
  }
  // 背部/上方锯齿长带
  let ub = ()
  for k in range(14) { ub.push(P(470 + k * 12, 336 + if calc.even(k) { 0 } else { -8 })) }
  draw.line(..ub, stroke: med)
  lab(560, 398, "u")

  // v：两只小山羊
  beast(700, 362, s: 0.9, flip: 1, horns: true)
  beast(738, 366, s: 0.85, flip: -1, horns: true)
  lab(662, 398, "v")

  // w：复合兽群（兽首、卷尾、鸟）
  for k in range(3) {
    beast(872 + k * 56, 362, s: 1.2, flip: 1, horns: true, longtail: true)
    draw.circle(P(900 + k * 56, 344), radius: 11 * u, fill: white, stroke: med)
    draw.hobby(P(908 + k * 56, 350), P(930 + k * 56, 344), P(936 + k * 56, 358), stroke: med)
  }
  bird(1024, 350, s: 1.1)
  lab(876, 398, "w")

  // ================= 第 5 行：x–bb =================
  // x：兽鸟行列（山羊、卷角兽、飞鸟交替）
  beast(58, 484, s: 1.3, flip: 1, horns: true)
  beast(112, 478, s: 1.25, flip: 1, horns: true, longtail: true)
  bird(158, 462, s: 1.3)
  beast(194, 482, s: 1.2, flip: 1, horns: true)
  // 顶部长条框
  draw.line(P(24, 444), P(220, 440), stroke: med)
  draw.line(P(24, 440), P(24, 456), stroke: med)
  lab(36, 482, "x")

  // y：奔跑的兽群（自左向右跃动）
  beast(300, 478, s: 1.4, flip: 1, horns: true, longtail: true)
  beast(364, 470, s: 1.4, flip: 1, horns: true, longtail: true)
  beast(428, 482, s: 1.35, flip: 1, horns: true)
  // 上方跃起的小兽/长曲尾
  draw.hobby(P(286, 436), P(330, 424), P(372, 432), P(410, 420), stroke: bold)
  lab(356, 486, "y")

  // z：蝎子与人物
  // 蝎：身体 + 螯 + 弯尾
  draw.line(P(508, 460), P(524, 456), P(532, 468), P(520, 476), P(506, 472), close: true, fill: white, stroke: med)
  draw.line(P(532, 468), P(548, 462), P(558, 448), P(552, 434), stroke: med)
  draw.line(P(552, 434), P(542, 430), stroke: med)
  draw.line(P(508, 464), P(496, 454), P(494, 444), stroke: med)
  draw.line(P(510, 472), P(496, 482), P(490, 492), stroke: med)
  person(538, 486, s: 1.1, pose: "座")
  lab(518, 480, "z")

  // aa：兽群（3 只带角兽行进）
  for k in range(3) {
    beast(600 + k * 68, 478, s: 1.45, flip: 1, horns: true, longtail: true)
  }
  // 上方锯齿/小兽
  let aa = ()
  for k in range(10) { aa.push(P(590 + k * 16, 448 + if calc.even(k) { 0 } else { -8 })) }
  draw.line(..aa, stroke: thin)
  lab(650, 484, "aa")

  // bb：小人物群与零散残段
  person(848, 480, s: 1.2, pose: "walk", dir: 1)
  person(884, 478, s: 1.2, pose: "座")
  draw.line(P(906, 470), P(960, 466), stroke: med)
  draw.line(P(960, 466), P(1000, 470), P(1050, 462), stroke: med)
  for k in range(3) { draw.line(P(920 + k * 30, 480), P(950 + k * 30, 476), stroke: thin) }
  lab(806, 494, "bb")
})
