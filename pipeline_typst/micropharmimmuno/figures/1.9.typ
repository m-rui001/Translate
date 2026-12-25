// =====================================================================
// 图 1.9 —— 造血过程：多能造血干细胞分化为髓系与淋系各类血细胞
// 原图：1.9.jpg（936×826）
// 布局：顶部多能干细胞的自我更新弧线箭头 → 左右两条主分支（髓系 / 淋系）
//       → 各终末细胞；灰色粗线为分化路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 826
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let gray = rgb("#8e8e8e")
#let purple = rgb("#9a5ab8")
#let purple-l = rgb("#e2d2ee")
#let purple-d = rgb("#6e3c8c")
#let pink = rgb("#e8b6c8")
#let pink-l = rgb("#f7e3ea")

// 胞体（可带波浪）与细胞核
#let cell(cx, cy, rx, ry, fill: purple-l, edge: rgb("#b99ccf"), wob: 0.04, sw: 1.4pt) = {
  let pts = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + wob * calc.sin(3 * t + 0.6) + 0.4 * wob * calc.cos(5 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: st(edge, sw), close: true)
}
#let nucleus(cx, cy, rx, ry, fill: purple, edge: purple-d, sw: 1pt) = {
  let pts = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.06 * calc.sin(2 * t + 0.4)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: st(edge, sw), close: true)
  circle(cx - rx * 0.25, cy - ry * 0.25, rx * 0.42, fill: rgb("#c49bda"), stroke: none)
}
// 箭头（灰色粗线）
#let arrow(a, b, w: 4pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, w),
    mark: (end: "triangle", fill: gray, scale: 1.9))
}
// 树状分支线（水平线 + 若干向下的箭头）
#let branch(y, x0, x1, xs, y2, w: 4pt) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(gray, w))
  for x in xs { arrow((x, y), (x, y2), w: w) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部：多能造血干细胞及自我更新 ----
  circle(490, 24, 19, fill: purple-l, stroke: rgb("#b99ccf") + 1.4pt)
  nucleus(492, 24, 13, 13, fill: purple)
  txt(430, 60, [多能造血], size: 6.6pt)
  txt(430, 78, [干细胞（造血干细胞）], size: 6.6pt)
  txt(610, 36, [分裂后，], size: 6.3pt, anchor: "west")
  txt(610, 52, [部分细胞保持], size: 6.3pt, anchor: "west")
  txt(610, 68, [干细胞。], size: 6.3pt, anchor: "west")
  // 自我更新弧形箭头（自干细胞右侧绕回左侧水平分支）
  curve(((512, 22), (576, 22), (606, 62), (576, 104), (500, 118), (462, 124)), stroke: st(gray, 4pt))
  pl(((448, 125), (466, 116), (468, 134)), fill: gray, stroke: none, close: true)

  // ---- 主分支：髓系 / 淋系 ----
  branch(128, 170, 705, (170, 705), 180)
  txt(465, 162, [干细胞沿两条路径之一分化，取决于], size: 6.6pt)
  txt(465, 181, [所接收的化学信号。], size: 6.6pt)

  // 髓系干细胞与淋系干细胞
  for (x, label) in ((170, [髓系干细胞]), (705, [淋巴系干细胞])) {
    circle(x, 202, 20, fill: purple-l, stroke: rgb("#b99ccf") + 1.4pt)
    nucleus(x + 2, 202, 13, 13, fill: purple)
    txt(x + 12, 266, label, size: 6.8pt)
  }

  // ---- 髓系分支 ----
  branch(292, 60, 450, (60, 178, 312, 450), 320)
  // 巨核细胞（大型多刺细胞）
  let mk = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.20 * calc.sin(7 * t) + 0.10 * calc.cos(11 * t)
    (60 + 56 * r * calc.cos(t), 392 + 52 * r * calc.sin(t))
  })
  curve(mk, fill: rgb("#d9c2e6"), stroke: st(rgb("#b08fc4"), 1.4pt), close: true)
  nucleus(56, 392, 30, 24, fill: purple)
  circle(52, 388, 12, fill: rgb("#c49bda"), stroke: none)
  txt(58, 480, [巨核细胞], size: 6.6pt)
  arrow((60, 508), (60, 552))
  // 血小板（小碎片）
  for (x, y, a) in ((46, 574, -0.5), (62, 568, 0.4), (74, 580, 0.9), (50, 588, 0.2), (66, 596, -0.7), (80, 596, 0.5)) {
    let pp = ((x - 5 * calc.cos(a), y - 5 * calc.sin(a)), (x, y - 3), (x + 5 * calc.cos(a), y + 5 * calc.sin(a)), (x, y + 3))
    curve(pp, fill: rgb("#e8c2a8"), stroke: st(rgb("#c08a62"), 0.9pt), close: true)
  }
  txt(60, 636, [血小板], size: 6.6pt)

  // 红细胞
  circle(178, 348, 15, fill: rgb("#c4523a"), stroke: rgb("#9c3a26") + 1pt)
  circle(178, 348, 9, fill: rgb("#d2694c"), stroke: none)
  txt(178, 390, [红细胞], size: 6.6pt)

  // 肥大细胞
  let mast = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    let r = 1 + 0.12 * calc.sin(3 * t + 1)
    (312 + 34 * r * calc.cos(t), 350 + 21 * r * calc.sin(t))
  })
  curve(mast, fill: purple-l, stroke: st(rgb("#b99ccf"), 1.3pt), close: true)
  for (x, y) in ((300, 344), (314, 340), (326, 348), (306, 358), (320, 360), (290, 352), (332, 342)) {
    circle(x, y, 2.2, fill: purple, stroke: none)
  }
  txt(312, 390, [肥大细胞], size: 6.6pt)

  // 成髓细胞
  circle(450, 350, 20, fill: purple-l, stroke: rgb("#b99ccf") + 1.4pt)
  nucleus(452, 350, 13, 13, fill: purple)
  txt(450, 390, [成髓细胞], size: 6.6pt)

  // 成髓细胞 → 四种髓系白细胞
  draw.line(P(450, 370), P(450, 490), stroke: st(gray, 4pt))
  branch(490, 248, 560, (248, 385, 465, 560), 502)
  // 嗜碱性粒细胞
  circle(248, 522, 25, fill: purple-l, stroke: rgb("#b99ccf") + 1.3pt)
  nucleus(248, 522, 16, 16, fill: purple)
  for (x, y) in ((236, 510), (248, 504), (258, 512), (238, 528), (250, 536), (262, 528), (246, 520), (260, 520)) {
    circle(x, y, 2.4, fill: rgb("#4a2a6a"), stroke: none)
  }
  txt(248, 570, [嗜碱性粒细胞], size: 6.4pt)
  // 中性粒细胞（分叶核）
  circle(385, 522, 25, fill: pink-l, stroke: rgb("#d9a4b6") + 1.3pt)
  nucleus(376, 514, 9, 9, fill: purple)
  nucleus(390, 514, 8, 9, fill: purple)
  nucleus(383, 530, 9, 9, fill: purple)
  nucleus(396, 528, 7, 8, fill: purple)
  txt(380, 570, [中性粒细胞], size: 6.4pt)
  // 嗜酸性粒细胞（双叶核 + 红颗粒）
  circle(465, 522, 25, fill: rgb("#f7c9d0"), stroke: rgb("#e08a98") + 1.3pt)
  nucleus(460, 514, 10, 9, fill: purple)
  nucleus(470, 528, 10, 9, fill: purple)
  for (x, y) in ((452, 536), (460, 540), (476, 540), (482, 526), (450, 524), (474, 504), (458, 502), (478, 516)) {
    circle(x, y, 1.6, fill: rgb("#d8544a"), stroke: none)
  }
  txt(462, 570, [嗜酸性粒细胞], size: 6.4pt)
  // 单核细胞（马蹄形核）
  circle(560, 522, 25, fill: purple-l, stroke: rgb("#b99ccf") + 1.3pt)
  nucleus(554, 520, 9, 12, fill: purple)
  nucleus(568, 520, 9, 12, fill: purple)
  nucleus(561, 533, 16, 8, fill: purple)
  txt(560, 570, [单核细胞], size: 6.4pt)

  // 单核细胞 → 巨噬细胞 / 树突状细胞
  draw.line(P(560, 556), P(560, 622), stroke: st(gray, 4pt))
  branch(622, 465, 615, (465, 615), 654)
  // 巨噬细胞
  let mac = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + 0.16 * calc.sin(4 * t) + 0.06 * calc.cos(7 * t)
    (465 + 58 * r * calc.cos(t), 706 + 50 * r * calc.sin(t))
  })
  curve(mac, fill: rgb("#ece6f0"), stroke: st(rgb("#b8aac4"), 1.4pt), close: true)
  nucleus(466, 706, 24, 20, fill: purple)
  txt(465, 788, [巨噬细胞], size: 6.4pt)
  // 树突状细胞（多突起星形）
  let dc = range(44).map(i => {
    let t = i / 44 * 2 * calc.pi
    let r = 1 + 0.34 * calc.abs(calc.sin(4.5 * t)) + 0.08 * calc.sin(9 * t)
    (615 + 54 * r * calc.cos(t), 702 + 48 * r * calc.sin(t))
  })
  curve(dc, fill: rgb("#e6d8ee"), stroke: st(rgb("#a98cc0"), 1.4pt), close: true)
  nucleus(615, 704, 20, 17, fill: purple)
  // 放射状细长树突
  for i in range(10) {
    let a = i * 36deg + 12deg
    let r0 = 34
    let r1 = 66 + 12 * calc.sin(i * 1.7)
    draw.line(P(615 + r0 * calc.cos(a), 702 + r0 * calc.sin(a)),
              P(615 + r1 * calc.cos(a), 702 + r1 * calc.sin(a)), stroke: st(rgb("#a98cc0"), 1.4pt))
  }
  txt(615, 788, [树突状细胞], size: 6.4pt)

  // ---- 淋系分支 ----
  branch(292, 630, 790, (630, 790), 330)
  // 自然杀伤细胞（大颗粒淋巴细胞）
  circle(630, 356, 30, fill: rgb("#e2d2ee"), stroke: rgb("#b99ccf") + 1.4pt)
  nucleus(624, 352, 17, 15, fill: purple)
  for (x, y) in ((646, 344), (650, 360), (640, 372), (612, 368), (648, 330), (616, 340)) {
    circle(x, y, 2.6, fill: purple, stroke: none)
  }
  txt(640, 408, [自然杀伤细胞], size: 6.6pt)
  txt(640, 424, [（大颗粒], size: 6.6pt)
  txt(640, 440, [淋巴细胞）], size: 6.6pt)
  // 小淋巴细胞
  circle(790, 356, 20, fill: purple-l, stroke: rgb("#b99ccf") + 1.4pt)
  nucleus(792, 356, 13, 13, fill: purple)
  txt(795, 402, [小淋巴细胞], size: 6.6pt)

  // 小淋巴细胞 → T / B 淋巴细胞
  arrow((785, 384), (722, 468), w: 3.2pt)
  arrow((798, 384), (838, 468), w: 3.2pt)
  circle(715, 494, 21, fill: rgb("#cfe0c8"), stroke: rgb("#7fa06f") + 1.3pt)
  nucleus(717, 494, 13, 13, fill: purple)
  txt(716, 530, [T 淋巴细胞], size: 6.4pt)
  circle(840, 494, 21, fill: pink-l, stroke: rgb("#d9a4b6") + 1.3pt)
  nucleus(842, 494, 13, 13, fill: purple)
  txt(842, 530, [B 淋巴细胞], size: 6.4pt)
  // B 淋巴细胞 → 浆细胞
  arrow((846, 518), (846, 560), w: 3.2pt)
  circle(846, 584, 24, fill: pink-l, stroke: rgb("#d9a4b6") + 1.3pt)
  nucleus(840, 588, 14, 12, fill: purple)
  txt(852, 626, [浆细胞], size: 6.6pt)
})
