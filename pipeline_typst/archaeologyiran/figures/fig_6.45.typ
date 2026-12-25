// =====================================================================
// 图 6.45 —— 滚筒印章与印痕（a–i）
// 原图：figures/fig_6.45.jpg（1044×348）
// 说明：上排 a、b、c 为圆形印痕线描；g 为圆柱形印章本体及展开印痕；
//       h 为小印章及展开印痕；下排 d、e、f 为残圆印痕线描；
//       i 为圆形印痕线描与两幅实物照片（灰阶示意）；底部 25 mm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1044
#let H = 348
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#131313")
#let ln = (paint: ink, thickness: 0.8pt)
#let ln2 = (paint: ink, thickness: 0.5pt)

// 字母标注
#let lab(x, y, s, sz: 7.5pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 虚线圆边界
#let dotcircle(cx, cy, r) = {
  let pts = ()
  for k in range(40) { let a = k * 9deg; pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a))) }
  draw.line(..pts, close: true, stroke: (paint: ink, thickness: 0.45pt, dash: (2.2pt, 2.6pt)))
}
// 圆印痕外框
#let sealcircle(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln)
// 内部简笔人形（小型）
#let fig(x, y, s: 1, arms: true) = {
  draw.circle(P(x, y - 16 * s), radius: 6 * s * u, fill: white, stroke: ln2)
  draw.line(P(x, y - 10 * s), P(x, y + 10 * s), stroke: ln2)
  if arms {
    draw.line(P(x, y - 6 * s), P(x - 10 * s, y + 2 * s), stroke: ln2)
    draw.line(P(x, y - 6 * s), P(x + 10 * s, y + 2 * s), stroke: ln2)
  }
  draw.line(P(x, y + 10 * s), P(x - 6 * s, y + 24 * s), stroke: ln2)
  draw.line(P(x, y + 10 * s), P(x + 6 * s, y + 24 * s), stroke: ln2)
}
// 简笔四足动物/羊
#let beast(x, y, s: 1, flip: 1) = {
  draw.line(P(x - 14 * s * flip, y), P(x, y - 7 * s), P(x + 16 * s * flip, y - 2 * s),
    P(x + 18 * s * flip, y + 6 * s), P(x - 12 * s * flip, y + 6 * s), close: true, fill: white, stroke: ln2)
  for dx in (-10, -2, 6, 12) { draw.line(P(x + dx * s * flip, y + 6 * s), P(x + (dx - 1) * s * flip, y + 20 * s), stroke: ln2) }
  draw.line(P(x + 18 * s * flip, y + 2 * s), P(x + 26 * s * flip, y - 4 * s), stroke: ln2)
  draw.line(P(x + 24 * s * flip, y - 4 * s), P(x + 24 * s * flip, y - 16 * s), stroke: ln2)
}
// 简笔鸟
#let birdie(x, y, s: 1) = {
  draw.line(P(x - 12 * s, y), P(x, y - 8 * s), P(x + 12 * s, y), P(x, y + 6 * s), close: true,
    fill: white, stroke: ln2)
  draw.line(P(x + 10 * s, y - 2 * s), P(x + 20 * s, y + 4 * s), stroke: ln2)
  draw.line(P(x - 4 * s, y + 6 * s), P(x - 8 * s, y + 18 * s), stroke: ln2)
  draw.line(P(x + 4 * s, y + 6 * s), P(x + 6 * s, y + 18 * s), stroke: ln2)
}
// 竖条纹柱
#let pillar(x, y0, y1, n: 4) = {
  for k in range(n) {
    draw.line(P(x - 10 + k * 7, y0), P(x - 10 + k * 7, y1), stroke: (paint: ink, thickness: 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：圆形印痕（密集曲线与点纹） =================
  sealcircle(72, 66, 48)
  for k in range(5) {
    let pts = ()
    for j in range(9) {
      let a = (j * 28 - 30 + k * 14) * 1deg
      let r = 12 + k * 7
      pts.push(P(72 + r * calc.cos(a), 66 + r * calc.sin(a) * 0.75))
    }
    draw.hobby(..pts, stroke: ln2)
  }
  for (dx, dy) in ((40, 32), (76, 26), (102, 40), (40, 86), (72, 100), (104, 84), (64, 58), (82, 70)) {
    draw.circle(P(dx, dy), radius: 4 * u, fill: white, stroke: ln2)
  }
  lab(72, 128, "a")

  // ================= b：圆印痕（站立人物 + 两侧蛇形） =================
  dotcircle(212, 66, 50)
  // 中央站立人物
  fig(212, 68, s: 1.35)
  // 人物体外框（长方）
  draw.line(P(198, 84), P(228, 84), P(230, 104), P(196, 104), close: true, stroke: ln2)
  // 两侧蛇/波状纹
  for (bx, dir) in ((166, 1), (258, -1)) {
    let pts = ()
    for k in range(11) {
      let y = 24 + k * 8
      pts.push(P(bx + dir * 7 * calc.sin(k * 0.9), y))
    }
    draw.hobby(..pts, stroke: ln2)
    draw.line(P(bx + dir * 7, 24), P(bx + dir * 12, 30), stroke: ln2)
    draw.line(P(bx + dir * 7, 24), P(bx + dir * 2, 30), stroke: ln2)
  }
  for k in range(6) { draw.line(P(188 + k * 8, 22), P(190 + k * 8, 34), stroke: ln2) }
  lab(212, 128, "b")

  // ================= c：圆印痕（双鸟/双兽对称 + 中央柱） =================
  sealcircle(354, 66, 50)
  draw.circle(P(354, 66), radius: 40 * u, fill: none, stroke: ln2)
  birdie(324, 52, s: 1.15)
  birdie(384, 52, s: 1.15)
  birdie(324, 92, s: 1.05)
  birdie(384, 92, s: 1.05)
  pillar(354, 44, 92, n: 3)
  draw.line(P(340, 30), P(354, 22), P(368, 30), stroke: ln2)
  draw.line(P(338, 104), P(354, 112), P(370, 104), stroke: ln2)
  lab(354, 128, "c")

  // ================= g：滚筒印章本体 + 展开印痕 =================
  // 本体（细长圆柱，顶部缺口）
  draw.line(P(470, 30), P(486, 24), P(492, 34), P(494, 112), P(482, 122), P(468, 114), close: true,
    fill: white, stroke: ln)
  draw.line(P(480, 28), P(482, 118), stroke: ln2)
  draw.line(P(488, 32), P(489, 114), stroke: ln2)
  // 展开印痕（长方形，内有两组人物与兽）
  sealcircle(548, 66, 46)
  // 左半：人物与兽
  fig(522, 60, s: 1.1)
  beast(540, 82, s: 0.9, flip: 1)
  // 右半：多柱建筑与人物
  draw.line(P(554, 44), P(586, 44), P(588, 92), P(556, 94), close: true, stroke: ln2)
  for k in range(3) { draw.line(P(560 + k * 9, 52), P(560 + k * 9, 88), stroke: ln2) }
  for k in range(4) { draw.line(P(558, 58 + k * 9), P(586, 58 + k * 9), stroke: ln2) }
  fig(574, 68, s: 0.9)
  draw.line(P(508, 38), P(520, 30), P(530, 40), stroke: ln2)
  lab(514, 128, "g")

  // ================= h：小印章 + 小展开印痕 =================
  // 小印章本体（圆角小方块）
  draw.line(P(632, 40), P(652, 34), P(664, 44), P(662, 82), P(646, 90), P(630, 80), close: true,
    fill: white, stroke: ln)
  draw.line(P(638, 46), P(656, 42), stroke: ln2)
  draw.line(P(640, 60), P(656, 56), stroke: ln2)
  draw.line(P(640, 72), P(658, 68), stroke: ln2)
  // 小展开印痕（圆内：站立人物与兽）
  dotcircle(706, 66, 40)
  fig(694, 62, s: 1.0)
  beast(724, 82, s: 0.75, flip: 1)
  for k in range(4) { draw.line(P(684 + k * 8, 36), P(686 + k * 8, 48), stroke: ln2) }
  lab(706, 120, "h")

  // ================= d：残圆印痕（左大弧，人物群） =================
  // 左半虚线弧（只保留左侧弧）
  let arc = ()
  for k in range(22) {
    let a = (100 + k * 10) * 1deg
    arc.push(P(108 + 98 * calc.cos(a), 248 + 92 * calc.sin(a)))
  }
  draw.line(..arc, stroke: (paint: ink, thickness: 0.5pt, dash: (2.4pt, 2.6pt)))
  // 人物群（两位大人物 + 小人物）
  fig(58, 244, s: 1.5)
  fig(100, 238, s: 1.5)
  fig(138, 246, s: 1.3)
  // 中间竖条纹柱
  pillar(112, 236, 286, n: 4)
  draw.line(P(88, 288), P(108, 286), P(128, 290), P(112, 302), close: true, fill: white, stroke: ln2)
  // 左侧蛇形
  let s1 = ()
  for k in range(10) { s1.push(P(24 + 8 * calc.sin(k * 0.9), 204 + k * 10)) }
  draw.hobby(..s1, stroke: ln2)
  lab(20, 322, "d")

  // ================= e：圆印痕（多人物 + 柱列） =================
  dotcircle(250, 244, 62)
  fig(196, 232, s: 1.2)
  fig(222, 224, s: 1.3)
  fig(298, 230, s: 1.3)
  fig(318, 248, s: 1.2)
  pillar(254, 224, 290, n: 4)
  draw.line(P(238, 292), P(266, 288), P(288, 296), P(262, 310), close: true, fill: white, stroke: ln2)
  // 顶部小兽与波浪
  beast(250, 190, s: 0.85, flip: 1)
  lab(250, 322, "e")

  // ================= f：圆印痕（人物 + 大柱 + 树） =================
  dotcircle(400, 244, 60)
  fig(358, 236, s: 1.25)
  fig(442, 234, s: 1.25)
  pillar(398, 230, 292, n: 5)
  // 棕榈树/树形
  for k in range(7) {
    let a = (200 + k * 25) * 1deg
    draw.line(P(400, 226), P(400 + 24 * calc.cos(a), 226 + 20 * calc.sin(a)), stroke: ln2)
  }
  draw.line(P(400, 226), P(400, 250), stroke: ln2)
  draw.line(P(344, 300), P(398, 308), P(452, 298), stroke: ln2)
  lab(400, 322, "f")

  // ================= i：印痕线描 + 两幅实物照片 =================
  // 线描（圆：放射枝状纹）
  sealcircle(576, 248, 52)
  for k in range(7) {
    let a = k * 360deg / 7
    draw.line(P(576, 248), P(576 + 38 * calc.cos(a), 248 + 38 * calc.sin(a)), stroke: ln2)
    draw.line(P(576 + 20 * calc.cos(a), 248 + 20 * calc.sin(a)),
      P(576 + 20 * calc.cos(a) + 12 * calc.cos(a + 70deg), 248 + 20 * calc.sin(a) + 12 * calc.sin(a + 70deg)), stroke: ln2)
    draw.line(P(576 + 20 * calc.cos(a), 248 + 20 * calc.sin(a)),
      P(576 + 20 * calc.cos(a) + 12 * calc.cos(a - 70deg), 248 + 20 * calc.sin(a) + 12 * calc.sin(a - 70deg)), stroke: ln2)
  }
  draw.circle(P(576, 248), radius: 10 * u, fill: white, stroke: ln2)
  lab(576, 318, "i")

  // 实物照片 1（灰阶，圆形，带枝状浮雕）
  draw.circle(P(716, 250), radius: 62 * u, fill: rgb("#6e6e6e"), stroke: rgb("#444444"))
  for k in range(7) {
    let a = k * 360deg / 7 + 20deg
    draw.line(P(716, 250), P(716 + 44 * calc.cos(a), 250 + 44 * calc.sin(a)),
      stroke: (paint: rgb("#3a3a3a"), thickness: 1.6pt))
    draw.line(P(716 + 24 * calc.cos(a), 250 + 24 * calc.sin(a)),
      P(716 + 24 * calc.cos(a) + 14 * calc.cos(a + 60deg), 250 + 24 * calc.sin(a) + 14 * calc.sin(a + 60deg)),
      stroke: (paint: rgb("#3a3a3a"), thickness: 1.4pt))
  }
  draw.circle(P(716, 250), radius: 12 * u, fill: rgb("#8a8a8a"), stroke: rgb("#3a3a3a"))
  // 实物照片 2（更大，深灰圆）
  draw.circle(P(930, 228), radius: 112 * u, fill: rgb("#555555"), stroke: rgb("#333333"))
  draw.circle(P(930, 228), radius: 86 * u, fill: rgb("#4a4a4a"), stroke: rgb("#2e2e2e"))
  for k in range(7) {
    let a = k * 360deg / 7 + 10deg
    draw.line(P(930, 228), P(930 + 62 * calc.cos(a), 228 + 62 * calc.sin(a)),
      stroke: (paint: rgb("#2c2c2c"), thickness: 2.4pt))
    draw.line(P(930 + 34 * calc.cos(a), 228 + 34 * calc.sin(a)),
      P(930 + 34 * calc.cos(a) + 20 * calc.cos(a + 55deg), 228 + 34 * calc.sin(a) + 20 * calc.sin(a + 55deg)),
      stroke: (paint: rgb("#2c2c2c"), thickness: 2pt))
    draw.line(P(930 + 34 * calc.cos(a), 228 + 34 * calc.sin(a)),
      P(930 + 34 * calc.cos(a) + 20 * calc.cos(a - 55deg), 228 + 34 * calc.sin(a) + 20 * calc.sin(a - 55deg)),
      stroke: (paint: rgb("#2c2c2c"), thickness: 2pt))
  }
  draw.circle(P(930, 228), radius: 16 * u, fill: rgb("#6a6a6a"), stroke: rgb("#2c2c2c"))

  // ================= 比例尺 25 mm =================
  let sx0 = 456
  let sy = 338
  draw.line(P(sx0, sy), P(sx0 + 70, sy), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx0, sy - 5), P(sx0, sy + 5), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(sx0 + 70, sy - 5), P(sx0 + 70, sy + 5), stroke: (paint: ink, thickness: 1pt))
  lab(sx0 + 35, sy - 12, "25 mm", sz: 7pt)
})
