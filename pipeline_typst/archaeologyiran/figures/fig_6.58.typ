// =====================================================================
// 图 6.58 —— 印章与印痕图录（a–m）
// 原图：figures/fig_6.58.jpg（1013×826）
// 说明：虚线框为印痕边界。a 举物列队人物；b 罐群、羊群与鸟；c 卵石面
//       交错动物；d 长幅兽群行进（列豹、山羊、锯齿山形）；e 两位弓手；
//       f 宴饮场景（上列五杯、下坐二人与方炉）；g 双山羊；
//       h 负旗标双山羊；i 人物、四罐、飞鸟与谷穗；j 两列高杯（共十件）；
//       k 狮羊搏斗；l 载人船形器；m 螺旋纹与箭头。各带小写字母编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1013
#let H = 826
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let thin = (paint: ink, thickness: 0.7pt)
#let med = (paint: ink, thickness: 1pt)
#let dashbox = (paint: rgb("#444444"), thickness: 0.5pt, dash: (4pt, 3pt))

// 字母编号
#let lab(x, y, s) = draw.content(P(x, y), text(size: 9pt)[#s], anchor: "center")
// 虚线印痕框
#let dbox(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: dashbox)

// 简笔人物：cx 中心，s 尺度，pose: "raise" 举手 / "sit" 坐 / "walk" 行走 / "archer" 张弓
#let person(cx, cy, s: 1, pose: "raise", dir: 1) = {
  draw.circle(P(cx, cy - 30 * s), radius: 9 * s * u, fill: white, stroke: med)
  draw.line(P(cx, cy - 20 * s), P(cx, cy + 12 * s), stroke: med)
  if pose == "raise" {
    draw.line(P(cx, cy - 14 * s), P(cx - 14 * s, cy - 30 * s), stroke: med)
    draw.line(P(cx, cy - 14 * s), P(cx + 14 * s, cy - 30 * s), stroke: med)
  } else if pose == "弓手" {
    draw.line(P(cx, cy - 14 * s), P(cx + dir * 16 * s, cy - 20 * s), stroke: med)
    draw.line(P(cx, cy - 8 * s), P(cx + dir * 14 * s, cy - 4 * s), stroke: med)
  } else {
    draw.line(P(cx, cy - 12 * s), P(cx - 10 * s * dir, cy + 4 * s), stroke: med)
    draw.line(P(cx, cy - 12 * s), P(cx + 12 * s * dir, cy - 2 * s), stroke: med)
  }
  if pose == "sit" {
    draw.line(P(cx, cy + 12 * s), P(cx - 14 * s, cy + 14 * s), P(cx - 18 * s, cy + 24 * s), stroke: med)
    draw.line(P(cx, cy + 12 * s), P(cx + 14 * s, cy + 14 * s), P(cx + 18 * s, cy + 24 * s), stroke: med)
  } else {
    draw.line(P(cx, cy + 12 * s), P(cx - 9 * s, cy + 34 * s), stroke: med)
    draw.line(P(cx, cy + 12 * s), P(cx + 9 * s, cy + 34 * s), stroke: med)
  }
}

// 高杯（beaker）
#let beaker(cx, cy, w: 16, h: 34) = {
  draw.line(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy - h / 2), P(cx + w * 0.36, cy + h / 2),
    P(cx - w * 0.36, cy + h / 2), close: true, fill: white, stroke: med)
}
// 简笔山羊/羚羊：cx,cy 身中心，s 尺度，flip 朝向
#let goat(cx, cy, s: 1, flip: 1, horn: true) = {
  draw.line(P(cx - 22 * s * flip, cy - 6 * s), P(cx - 4 * s * flip, cy - 14 * s), P(cx + 18 * s * flip, cy - 8 * s),
    P(cx + 24 * s * flip, cy + 2 * s), P(cx + 12 * s * flip, cy + 8 * s), P(cx - 14 * s * flip, cy + 8 * s),
    close: true, fill: white, stroke: med)
  for dx in (-16, -8, 8, 16) {
    draw.line(P(cx + dx * s * flip, cy + 8 * s), P(cx + (dx - 4) * s * flip, cy + 26 * s), stroke: med)
  }
  draw.line(P(cx + 22 * s * flip, cy - 4 * s), P(cx + 34 * s * flip, cy - 14 * s), stroke: med)
  // 长角向后弯
  if horn {
    draw.hobby(P(cx + 30 * s * flip, cy - 16 * s), P(cx + 22 * s * flip, cy - 34 * s),
      P(cx + 2 * s * flip, cy - 38 * s), P(cx - 10 * s * flip, cy - 28 * s), stroke: med)
  }
  // 短尾
  draw.line(P(cx - 22 * s * flip, cy - 4 * s), P(cx - 30 * s * flip, cy - 12 * s), stroke: med)
  draw.circle(P(cx + 28 * s * flip, cy - 10 * s), radius: 1.4 * s * u, fill: ink, stroke: none)
}

// 简笔狮/豹（行进，长尾上卷）
#let feline(cx, cy, s: 1, flip: 1) = {
  draw.line(P(cx - 28 * s * flip, cy - 8 * s), P(cx - 6 * s * flip, cy - 20 * s), P(cx + 20 * s * flip, cy - 14 * s),
    P(cx + 30 * s * flip, cy - 2 * s), P(cx + 24 * s * flip, cy + 10 * s), P(cx - 12 * s * flip, cy + 12 * s),
    P(cx - 26 * s * flip, cy + 6 * s), close: true, fill: white, stroke: med)
  // 腿（迈步）
  draw.line(P(cx - 20 * s * flip, cy + 10 * s), P(cx - 28 * s * flip, cy + 30 * s), stroke: med)
  draw.line(P(cx - 8 * s * flip, cy + 10 * s), P(cx - 2 * s * flip, cy + 32 * s), stroke: med)
  draw.line(P(cx + 10 * s * flip, cy + 10 * s), P(cx + 4 * s * flip, cy + 30 * s), stroke: med)
  draw.line(P(cx + 20 * s * flip, cy + 8 * s), P(cx + 30 * s * flip, cy + 26 * s), stroke: med)
  // 头与耳
  draw.circle(P(cx + 32 * s * flip, cy - 10 * s), radius: 11 * s * u, fill: white, stroke: med)
  draw.line(P(cx + 28 * s * flip, cy - 20 * s), P(cx + 30 * s * flip, cy - 28 * s), P(cx + 36 * s * flip, cy - 20 * s), stroke: med)
  draw.circle(P(cx + 35 * s * flip, cy - 12 * s), radius: 1.6 * s * u, fill: ink, stroke: none)
  // 卷尾
  draw.hobby(P(cx - 26 * s * flip, cy - 6 * s), P(cx - 42 * s * flip, cy - 16 * s),
    P(cx - 40 * s * flip, cy - 36 * s), P(cx - 28 * s * flip, cy - 34 * s), stroke: med)
}
// 飞鸟
#let bird(cx, cy, s: 1) = {
  draw.line(P(cx - 14 * s, cy), P(cx, cy - 10 * s), P(cx + 14 * s, cy), P(cx, cy + 8 * s), close: true,
    fill: white, stroke: med)
  draw.line(P(cx + 12 * s, cy - 2 * s), P(cx + 24 * s, cy + 4 * s), stroke: med)
  draw.line(P(cx - 4 * s, cy + 8 * s), P(cx - 8 * s, cy + 22 * s), stroke: med)
  draw.line(P(cx + 4 * s, cy + 8 * s), P(cx + 6 * s, cy + 22 * s), stroke: med)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：五名举手人物列队（抬物/仪式） =================
  dbox(100, 6, 456, 158)
  for k in range(5) {
    person(140 + k * 66, 96, s: 1.35, pose: "raise")
    // 头顶横置圆柱/环（两臂所举）
    draw.line(P(126 + k * 66, 46), P(162 + k * 66, 42), stroke: med)
    draw.line(P(136 + k * 66, 34), P(152 + k * 66, 32), P(152 + k * 66, 54), stroke: med)
  }
  lab(128, 172, "a")

  // ================= b：罐群、羊群与鸟 =================
  dbox(486, 6, 758, 156)
  // 左侧：立罐与羊
  for k in range(3) { beaker(504 + k * 26, 110, w: 18, h: 34) }
  goat(520, 68, s: 0.95, flip: 1, horn: false)
  goat(566, 72, s: 0.9, flip: 1, horn: false)
  // 中央：叠罐与羊群
  for k in range(3) { beaker(626 + k * 24, 86, w: 16, h: 30) }
  beaker(650, 120, w: 18, h: 30)
  goat(640, 52, s: 0.85, flip: 1, horn: false)
  // 右侧：立人/鸟与长案
  draw.rect(P(706, 34), P(750, 46), fill: white, stroke: med)
  draw.line(P(708, 46), P(708, 120), stroke: med)
  draw.line(P(748, 46), P(748, 120), stroke: med)
  draw.line(P(712, 70), P(744, 70), stroke: med)
  draw.line(P(712, 96), P(744, 96), stroke: med)
  person(724, 88, s: 0.9, pose: "walk")
  bird(756, 68, s: 0.8)
  lab(530, 172, "b")

  // ================= c：卵石面交错动物 =================
  // 圆角卵石轮廓
  let pebble = ((802, 40), (822, 10), (900, 8), (960, 22), (976, 70), (968, 120),
    (930, 148), (860, 150), (812, 132), (794, 92))
  draw.line(..pebble.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: med)
  // 内部交错动物（简化波浪兽带 3 条）
  for r in range(3) {
    let y = 34 + r * 38
    let pts = ()
    for k in range(9) {
      let x = 812 + k * 19
      pts.push(P(x, y + 10 * calc.sin(k * 1.6 + r)))
    }
    draw.hobby(..pts, stroke: med)
    // 小兽头
    for k in (1, 4, 7) {
      let hx = 812 + k * 19
      draw.circle(P(hx, y + 10 * calc.sin(k * 1.6 + r) - 8), radius: 5 * u, fill: white, stroke: med)
    }
  }
  lab(890, 166, "c")

  // ================= d：长幅兽群行进 =================
  dbox(172, 164, 752, 320)
  // 锯齿山形（顶部一排）
  let mt = ()
  for k in range(14) {
    mt.push(P(196 + k * 18, 196 + if calc.even(k) { 0 } else { -14 }))
  }
  draw.line(..mt, stroke: med)
  // 第二排小山
  let mt2 = ()
  for k in range(12) {
    mt2.push(P(360 + k * 20, 190 + if calc.even(k) { 0 } else { -12 }))
  }
  draw.line(..mt2, stroke: thin)
  // 三只豹/狮（自左向右行进）
  feline(280, 246, s: 1.5, flip: 1)
  feline(450, 250, s: 1.5, flip: 1)
  feline(610, 248, s: 1.55, flip: 1)
  // 间隙的山羊
  goat(360, 272, s: 1.2, flip: 1)
  goat(530, 276, s: 1.15, flip: 1)
  goat(690, 270, s: 1.1, flip: 1)
  // 左端朝后的小兽
  goat(206, 254, s: 1.1, flip: -1)
  lab(184, 326, "d")

  // ================= e：两位弓手 =================
  dbox(804, 160, 968, 320)
  person(850, 242, s: 1.5, pose: "弓手", dir: -1)
  person(916, 240, s: 1.5, pose: "弓手", dir: -1)
  // 弓
  for bx in (824, 890) {
    draw.hobby(P(bx, 190), P(bx - 16, 222), P(bx - 10, 260), stroke: (paint: ink, thickness: 1.8pt))
    draw.line(P(bx, 190), P(bx - 10, 260), stroke: thin)
    draw.line(P(bx - 10, 224), P(bx - 44, 222), stroke: med)
  }
  lab(806, 330, "e")

  // ================= f：宴饮场景 =================
  dbox(36, 340, 342, 480)
  // 上排五只高杯/罐
  for k in range(5) { beaker(74 + k * 54, 372, w: 24, h: 40) }
  // 中央小方炉
  draw.rect(P(170, 398), P(194, 422), fill: white, stroke: med)
  draw.rect(P(176, 404), P(188, 416), fill: white, stroke: thin)
  // 左坐者（举杯）
  person(98, 430, s: 1.25, pose: "sit", dir: 1)
  draw.rect(P(110, 420), P(134, 434), fill: white, stroke: med)
  // 右坐者 + 圆坛
  person(268, 432, s: 1.25, pose: "sit", dir: -1)
  draw.circle(P(238, 444), radius: 16 * u, fill: white, stroke: med)
  draw.line(P(222, 444), P(254, 444), stroke: med)
  lab(58, 494, "f")

  // ================= g：双山羊（长尾卷曲） =================
  dbox(430, 340, 742, 478)
  goat(500, 420, s: 1.7, flip: 1)
  goat(650, 418, s: 1.7, flip: 1)
  lab(474, 490, "g")

  // ================= h：负旗标双山羊 =================
  dbox(786, 346, 988, 474)
  // 山羊 + 斜扛的带状旗标
  goat(848, 424, s: 1.5, flip: 1)
  goat(930, 422, s: 1.5, flip: 1)
  // 旗标（带条纹长条，斜向）
  draw.line(P(836, 380), P(884, 396), P(900, 420), P(858, 408), close: true, fill: white, stroke: med)
  for k in range(4) { draw.line(P(846 + k * 9, 386 + k * 5), P(864 + k * 9, 396 + k * 5), stroke: thin) }
  draw.line(P(918, 380), P(966, 396), P(982, 420), P(940, 408), close: true, fill: white, stroke: med)
  for k in range(4) { draw.line(P(928 + k * 9, 386 + k * 5), P(946 + k * 9, 396 + k * 5), stroke: thin) }
  lab(806, 484, "h")

  // ================= i：人物、四罐、飞鸟与谷穗 =================
  dbox(6, 486, 334, 644)
  // 左：坐者与坛
  person(54, 590, s: 1.2, pose: "sit", dir: 1)
  draw.circle(P(84, 600), radius: 14 * u, fill: white, stroke: med)
  // 中：圆罐与四瓶
  draw.circle(P(150, 568), radius: 26 * u, fill: white, stroke: med)
  for k in range(3) { beaker(120 + k * 26, 606, w: 16, h: 30) }
  // 右：站者与方座
  person(246, 566, s: 1.3, pose: "walk", dir: -1)
  draw.rect(P(226, 592), P(260, 618), fill: white, stroke: med)
  for k in range(3) { draw.line(P(232 + k * 9, 598), P(232 + k * 9, 612), stroke: thin) }
  // 顶：飞鸟与谷穗
  bird(120, 520, s: 1.1)
  draw.line(P(208, 504), P(214, 560), stroke: med)
  for k in range(7) {
    draw.line(P(210 + k * 3, 512 + k * 6), P(222 + k * 3, 506 + k * 6), stroke: thin)
  }
  draw.line(P(270, 504), P(262, 568), stroke: med)
  for k in range(6) { draw.line(P(266 - k * 2, 514 + k * 7), P(252 - k * 2, 508 + k * 7), stroke: thin) }
  lab(10, 656, "i")

  // ================= j：两列高杯（共十件） =================
  dbox(362, 516, 652, 640)
  for k in range(5) {
    beaker(388 + k * 52, 548, w: 30, h: 44)
    beaker(388 + k * 52, 606, w: 30, h: 44)
  }
  // 上下两行之间的分隔线
  draw.line(P(364, 577), P(650, 577), stroke: dashbox)
  lab(372, 644, "j")

  // ================= k：狮羊搏斗 =================
  dbox(700, 506, 1000, 638)
  // 左：狮扑羊（两只对向）
  feline(760, 572, s: 1.5, flip: 1)
  goat(860, 548, s: 1.4, flip: -1)
  // 右：狮咬羊
  feline(900, 588, s: 1.5, flip: -1)
  goat(952, 566, s: 1.35, flip: 1)
  // 重叠角/尾曲线
  draw.hobby(P(820, 530), P(880, 520), P(930, 534), stroke: med)
  draw.hobby(P(800, 600), P(850, 612), P(880, 600), stroke: med)
  lab(722, 638, "k")

  // ================= l：载人船形器 =================
  dbox(322, 660, 566, 800)
  // 船体（长椭圆，两端上翘）
  draw.hobby(P(342, 746), P(380, 766), P(450, 772), P(520, 764), P(552, 742), stroke: (paint: ink, thickness: 1.4pt))
  draw.hobby(P(342, 758), P(380, 778), P(450, 784), P(520, 776), P(552, 754), stroke: med)
  // 船内人物与器物
  person(392, 726, s: 1.1, pose: "sit", dir: 1)
  person(430, 722, s: 1.1, pose: "sit", dir: -1)
  draw.circle(P(470, 738), radius: 14 * u, fill: white, stroke: med)
  draw.rect(P(500, 730), P(528, 750), fill: white, stroke: med)
  // 船桨/杆
  draw.line(P(360, 730), P(540, 718), stroke: thin)
  draw.line(P(372, 720), P(368, 760), stroke: med)
  lab(326, 814, "l")

  // ================= m：螺旋纹与箭头 =================
  // 上下两条横线（印痕边界）
  draw.line(P(600, 674), P(716, 674), stroke: med)
  draw.line(P(600, 798), P(716, 798), stroke: med)
  // 螺旋线
  let spiral = ()
  for k in range(60) {
    let a = k * 0.42
    let r = 6 + k * 1.1
    spiral.push(P(658 + r * calc.cos(a), 742 + r * calc.sin(a) * 0.85))
  }
  draw.line(..spiral, stroke: (paint: ink, thickness: 2pt))
  // 螺旋上方的回钩
  draw.hobby(P(616, 706), P(650, 700), P(676, 712), P(660, 728), stroke: (paint: ink, thickness: 2pt))
  // 箭头（指向右）
  draw.line(P(664, 760), P(704, 754), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(704, 754), P(690, 744), P(692, 764), close: true, fill: ink, stroke: none)
  // 右侧小回钩
  draw.hobby(P(678, 780), P(700, 768), P(714, 778), stroke: med)
  lab(604, 820, "m")
})
