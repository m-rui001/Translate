// =====================================================================
// 图 5.6 —— 建筑群遗址平面图（Building 1、Building 2 及各空间）
// 原图：figures/fig_5.6.jpg（956×729）
// 说明：深灰粗带为墙体，浅灰为附加墙体，斜线填充为灰烬堆积，圆圈为石块，
//       黑色小长条为骨/角芯；虚线为探方边界与坑（Pit 1、Pit 2）；右下有指北针
//       与 0–2 m 比例尺。所有编号、空间名与图例均按原图位置保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 956
#let H = 729
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = rgb("#7d7d7d")
#let wall2 = rgb("#c9c9c9")
#let ln = (paint: ink, thickness: 0.6pt)
#let dash = (paint: ink, thickness: 0.7pt, dash: (5pt, 3pt))
#let dash2 = (paint: ink, thickness: 0.5pt, dash: (2pt, 2pt))
#let ln2 = (paint: ink, thickness: 0.4pt)

// 空间/对象文字标注
#let lbl(x, y, s, sz: 7.5pt, anchor: "center") = draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)

// 墙体多边形（深灰）
#let wl(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: wall, stroke: none)
// 附加墙体（浅灰）
#let wl2(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: wall2, stroke: none)

// 斜线填充区（灰烬堆积）
#let ashbox(pts, n: 9) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  for k in range(n) {
    let t = (k + 0.5) / n
    draw.line(P(x0 + (x1 - x0) * t - 4, y0 + 4), P(x0 + (x1 - x0) * t + 4, y1 - 4),
      stroke: (paint: ink, thickness: 0.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 探方边界（阶梯状虚线框） =================
  draw.line(P(227, 8), P(928, 8), P(928, 682), P(22, 682), P(22, 285), P(227, 285), close: true, stroke: dash)
  lbl(236, 6, "193/400", sz: 7pt)
  lbl(922, 6, "203/400", sz: 7pt)
  lbl(20, 282, "190/396", sz: 7pt)
  lbl(24, 696, "190/390", sz: 7pt)
  lbl(924, 696, "203/390", sz: 7pt)

  // ================= 左上图例 =================
  draw.rect(P(18, 62), P(56, 84), fill: wall, stroke: none)
  lbl(64, 74, "墙", anchor: "west")
  draw.rect(P(18, 94), P(56, 116), fill: wall2, stroke: ln)
  lbl(64, 106, "附加墙", anchor: "west")
  ashbox(((18, 126), (56, 126), (56, 146), (18, 146)), n: 6)
  lbl(64, 137, "灰烬", anchor: "west")
  draw.line(P(22, 166), P(36, 156), P(50, 162), P(46, 178), P(28, 180), close: true, fill: white, stroke: ln)
  lbl(64, 168, "石", anchor: "west")
  draw.line(P(30, 200), P(44, 198), P(46, 206), P(32, 208), close: true, fill: ink, stroke: none)
  lbl(64, 203, "骨/horn 岩芯", anchor: "west")

  // ================= Building 2（左侧，斜置） =================
  // 外墙（深灰粗带，逆时针近似四边）
  wl(((28, 330), (262, 298), (288, 318), (356, 590), (332, 616), (120, 678), (96, 660), (44, 356)))
  // 内院挖空
  draw.line(P(66, 350), P(254, 322), P(318, 580), P(124, 638), close: true, fill: white, stroke: ln)
  // 内部隔墙（深灰）
  wl(((176, 410), (200, 404), (232, 460), (208, 470)))
  wl(((150, 470), (210, 456), (230, 520), (176, 530)))
  // 浅灰附加墙体（左下角外部条带）
  wl2(((42, 566), (62, 558), (104, 620), (84, 630)))
  for k in range(4) { draw.line(P(48 + k * 10, 572), P(88 + k * 10, 626), stroke: ln2) }
  // 空间标注
  lbl(142, 398, "建筑 2")
  lbl(236, 400, "杵", sz: 6.5pt)
  lbl(242, 452, "空间 5")
  lbl(48, 512, "空间 16")
  lbl(300, 636, "空间 10")
  lbl(252, 546, "头骨", sz: 8pt)
  // 石器/石块
  for (cx, cy, r) in ((190, 322, 6), (164, 460, 9), (152, 470, 7), (176, 484, 8), (146, 500, 6),
      (176, 530, 8), (160, 542, 6), (186, 572, 5), (200, 590, 6), (170, 520, 5)) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#eeeeee"), stroke: ln)
  }
  // 斜线填充椭圆（灰烬）
  let epts = ()
  for k in range(24) {
    let a = k * 15deg
    epts.push(P(218 + 34 * calc.cos(a), 458 + 18 * calc.sin(a)))
  }
  draw.line(..epts, close: true, fill: white, stroke: ln)
  for k in range(6) { draw.line(P(194 + k * 9, 448), P(202 + k * 9, 468), stroke: ln2) }
  // 头骨示意（底部）
  for (sx, sy) in ((220, 570), (236, 590), (250, 562)) {
    draw.circle(P(sx, sy), radius: 8 * u, fill: white, stroke: ln)
    draw.circle(P(sx - 3, sy - 1), radius: 1.6 * u, fill: ink, stroke: none)
    draw.circle(P(sx + 3, sy - 1), radius: 1.6 * u, fill: ink, stroke: none)
    draw.line(P(sx - 2, sy + 5), P(sx + 2, sy + 5), stroke: ln2)
  }
  // 鸟骨：指向墙顶的斜线
  draw.line(P(188, 318), P(236, 300), stroke: ln)
  lbl(262, 278, "鸟骨", sz: 6.5pt)
  lbl(292, 348, "空间 6", sz: 6.5pt)

  // ================= 中央空地与 Pit 2 =================
  // Pit 2：倾斜虚线椭圆
  let pit2 = ()
  for k in range(36) {
    let a = k * 10deg
    let x0 = 0
    let y0 = 0
    // 旋转椭圆：长轴沿东北—西南方向
    pit2.push(P(408 + 60 * calc.cos(a) * 0.85 + 20 * calc.sin(a), 250 + 85 * calc.sin(a) * 0.9 - 40 * calc.cos(a)))
  }
  draw.line(..pit2, close: true, stroke: dash)
  draw.line(P(360, 160), P(468, 340), stroke: dash2)
  draw.line(P(360, 320), P(470, 190), stroke: dash2)
  lbl(436, 262, "坑 2")

  // ================= Building 1（右上横向建筑群） =================
  // 主墙体（斜向，自左中向右上）
  wl(((408, 390), (600, 352), (720, 322), (760, 286), (840, 322), (900, 360),
      (930, 372), (925, 398), (880, 390), (800, 368), (752, 350), (720, 394),
      (690, 360), (640, 372), (600, 380), (600, 436), (580, 440), (570, 392),
      (520, 400), (410, 416)))
  // 右侧近边缘弧墙
  draw.line(P(740, 300), P(750, 240), P(790, 196), P(850, 180), P(910, 188), P(932, 210),
    stroke: (paint: ink, thickness: 1.2pt))
  // 内部隔墙
  wl(((628, 352), (694, 340), (690, 392), (624, 402)))
  wl(((728, 330), (766, 320), (760, 376), (724, 384)))
  // 下方附加墙体（浅灰 U 形与曲墙）
  wl2(((364, 548), (392, 540), (396, 622), (450, 640), (510, 626), (524, 488), (556, 482), (560, 648), (444, 668), (360, 640)))
  draw.line(P(454, 640), P(500, 650), P(540, 640), stroke: (paint: wall2, thickness: 7pt))
  draw.line(P(520, 650), P(530, 560), P(580, 520), P(652, 500), P(700, 480),
    stroke: (paint: wall2, thickness: 8pt))
  draw.line(P(490, 640), P(500, 690), stroke: (paint: wall2, thickness: 9pt))
  // 坑/浅灰区
  wl2(((796, 380), (836, 372), (840, 440), (800, 446)))

  // 空间名称
  lbl(592, 116, "空间 2")
  lbl(636, 424, "建筑 1", sz: 9pt)
  lbl(658, 470, "空间 7")
  lbl(762, 452, "空间 8")
  lbl(902, 402, "空间 9")
  lbl(530, 476, "空间 15")
  lbl(774, 564, "空间 12")
  lbl(840, 274, "坑 1")
  lbl(482, 444, "墓葬 c801", sz: 7pt, anchor: "west")
  draw.circle(P(466, 446), radius: 4 * u, fill: ink, stroke: none)
  draw.line(P(470, 452), P(474, 468), stroke: ln)
  // 右侧大虚线椭圆（Pit 1 范围）
  let pit1 = ()
  for k in range(40) {
    let a = k * 9deg
    pit1.push(P(890 + 62 * calc.cos(a), 310 + 78 * calc.sin(a)))
  }
  draw.line(..pit1, close: true, stroke: dash)
  // Pit 1 内部虚线方形
  draw.line(P(866, 268), P(928, 262), P(932, 336), P(872, 342), close: true, stroke: dash2)

  // ================= 指北针与比例尺 =================
  draw.line(P(884, 620), P(884, 524), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(884, 524), P(876, 544), P(884, 538), P(892, 544), close: true, fill: ink, stroke: none)
  draw.line(P(872, 582), P(896, 582), stroke: ln)
  // 比例尺 0–2 metres
  let sx0 = 740
  let sy = 684
  let seg = 25
  for k in range(6) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 5),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
  lbl(sx0, sy - 10, "0", sz: 6pt)
  lbl(sx0 + 6 * seg, sy - 10, "2", sz: 6pt)
  lbl(sx0 + 3 * seg, sy + 16, "米", sz: 6pt)
})
