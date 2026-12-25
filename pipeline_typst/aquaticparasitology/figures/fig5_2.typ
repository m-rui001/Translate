// =====================================================================
// 图 5.2  单殖吸虫（Monogenea）单后吸器类与多后吸器类代表科形态对比
// 工作坐标 1580 x 1010（对应原图 1670 x 1083 的比例布局）；
// 左上原点，y 向下。左：Monopisthocotylea（Gyrodactylidae 等 3 科）；
// 右：Polyopisthocotylea（Polystomatidae 等 3 科）。
// =====================================================================
#set page(width: 20cm, height: 12.785cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1580
#let H = 1010
#let u = 20cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.4pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)
#let ln(a, b, sw: 1.4pt, col: rgb("#1e1e1e")) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: sw + col)

// 卵黄腺小细胞（沿体侧分布）
#let vitellaria(pts, r: 7, fill: rgb("#d8c8b8")) = {
  for p in pts {
    circ(p.at(0), p.at(1), r, fill: fill, stroke: 0.9pt + rgb("#8a8078"))
  }
}
// 圆形吸盘（带放射状小脊）
#let sucker(cx, cy, r, fill: rgb("#e8dcc0"), teeth: 14) = {
  circ(cx, cy, r, fill: fill, stroke: 1.6pt + rgb("#1e1e1e"))
  circ(cx, cy, r * 0.62, fill: rgb("#f6f0e2"), stroke: 1.2pt + rgb("#3e3e3e"))
  circ(cx, cy, r * 0.24, fill: rgb("#3e3e3e"))
  for k in range(teeth) {
    let a = (k * 360 / teeth) * 1deg
    ln((cx + calc.cos(a) * r * 0.68, cy + calc.sin(a) * r * 0.68), (cx + calc.cos(a) * r * 0.92, cy + calc.sin(a) * r * 0.92), sw: 1pt, col: rgb("#5e5e5e"))
  }
}
// 夹器（clamp，卵圆形带几丁质环）
#let clamp(cx, cy, rx, ry, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#d8c4a8"), stroke: 1.6pt + rgb("#1e1e1e"), angle: ang)
  ell(cx, cy, rx * 0.72, ry * 0.58, fill: rgb("#f0e8d2"), stroke: 1.2pt + rgb("#3e3e3e"), angle: ang)
  ell(cx, cy, rx * 0.42, ry * 0.3, fill: rgb("#8a8a8a"), stroke: 1pt + rgb("#2e2e2e"), angle: ang)
  ln((cx - rx * 0.6, cy), (cx + rx * 0.6, cy), sw: 1.2pt, col: rgb("#3e3e3e"))
}

#context canvas({
  draw.rect((0pt, 0pt), (20cm, -12.785cm), fill: white, stroke: none)

  // ===================== 顶部分组标题 =====================
  draw.rect(P(16, 12), P(770, 94), radius: 10pt, fill: rgb("#f8f4f0"), stroke: 2pt + rgb("#e0d8d0"))
  T(393, 54, [Monopisthocotylea], size: 15pt, bold: true)
  draw.rect(P(800, 12), P(1570, 94), radius: 10pt, fill: rgb("#f8e2e2"), stroke: 2pt + rgb("#e0c0c0"))
  T(1185, 54, [Polyopisthocotylea], size: 15pt, bold: true)

  // 六个科名框
  let fam(x0, x1, y0: 118, y1: 196, fill: rgb("#fdf9f0"), stroke: rgb("#e8dcc4")) = {
    draw.rect(P(x0, y0), P(x1, y1), radius: 8pt, fill: fill, stroke: 2pt + stroke)
  }
  fam(16, 208)
  T(112, 157, [Gyrodactylidae], size: 10.5pt)
  fam(282, 476)
  T(379, 157, [Dactylogyridae], size: 10.5pt)
  fam(536, 750)
  T(643, 157, [Monocotylidae], size: 10.5pt)
  fam(798, 1002, fill: rgb("#f8e4e4"), stroke: rgb("#e8c8c8"))
  T(907, 157, [Polystomatidae], size: 10.5pt)
  fam(1024, 1252, fill: rgb("#f8e4e4"), stroke: rgb("#e8c8c8"))
  T(1140, 157, [Diclidophoridae], size: 10.5pt)
  fam(1274, 1568, fill: rgb("#f8e4e4"), stroke: rgb("#e8c8c8"))
  T(1423, 157, [Hexabastomidae], size: 10.5pt)

  // 两个大面板
  draw.rect(P(14, 228), P(770, 994), radius: 8pt, fill: rgb("#fdf9f0"), stroke: 2pt + rgb("#e8dcc4"))
  draw.rect(P(800, 228), P(1570, 994), radius: 8pt, fill: rgb("#f8e2e2"), stroke: 2pt + rgb("#e8c8c8"))

  // ===================== 1. Gyrodactylidae（左一） =====================
  let gyro = rgb("#f2e6c4")
  // 体（细长，前部窄、后部宽，底端为盘状后吸器）
  blob(((150, 300), (182, 288), (222, 290), (252, 304), (270, 360), (280, 460), (300, 560), (318, 660), (322, 740), (310, 790), (250, 800), (140, 800), (90, 790), (78, 740), (86, 660), (100, 560), (120, 460), (130, 360)), fill: gyro, stroke: 2pt + rgb("#1e1e1e"))
  // 头端两叶与头腺（PRO）
  blob(((150, 300), (168, 258), (186, 262), (196, 300)), fill: gyro, stroke: 1.8pt + rgb("#1e1e1e"))
  blob(((206, 300), (214, 262), (232, 258), (254, 300)), fill: gyro, stroke: 1.8pt + rgb("#1e1e1e"))
  for p in ((166, 286), (178, 292), (220, 292), (232, 286), (160, 310), (238, 310)) {
    circ(p.at(0), p.at(1), 4.4, fill: rgb("#3e3e3e"))
  }
  for k in range(4) {
    curve(((172 + k * 16, 330), (170 + k * 16, 290), (168 + k * 16, 264)), stroke: 3pt + rgb("#d8c8a8"))
  }
  // 咽（M）
  circ(200, 386, 34, fill: rgb("#f6efd8"), stroke: 2pt + rgb("#1e1e1e"))
  circ(200, 386, 22, fill: rgb("#e4d8b4"), stroke: 1.4pt + rgb("#3e3e3e"))
  circ(200, 386, 8, fill: rgb("#3e3e3e"))
  for k in range(12) {
    let a = (k * 30) * 1deg
    ln((200 + calc.cos(a) * 22, 386 + calc.sin(a) * 22), (200 + calc.cos(a) * 33, 386 + calc.sin(a) * 33), sw: 1pt, col: rgb("#5e5e5e"))
  }
  // 肠（IN，灰蓝大椭圆）与幼虫（LA）
  blob(((156, 510), (200, 470), (250, 480), (288, 524), (290, 584), (252, 630), (204, 640), (160, 610), (144, 560)), fill: rgb("#c4c8c0"), stroke: 1.6pt + rgb("#3e3e3e"))
  circ(204, 580, 22, fill: rgb("#d8d4c0"), stroke: 1.4pt + rgb("#3e3e3e"))
  circ(204, 580, 12, fill: rgb("#b8b4a0"), stroke: 1pt + rgb("#3e3e3e"))
  // 卵巢（OV）与精巢（TE）
  circ(172, 668, 22, fill: rgb("#c8c0a8"), stroke: 1.6pt + rgb("#3e3e3e"))
  circ(232, 672, 22, fill: rgb("#c8c0a8"), stroke: 1.6pt + rgb("#3e3e3e"))
  circ(200, 690, 17, fill: rgb("#e0d4b4"), stroke: 1.4pt + rgb("#3e3e3e"))
  for p in ((150, 712, 12), (262, 712, 12)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#d8ccb0"), stroke: 1.2pt + rgb("#3e3e3e"))
  }
  // 后吸器（HK）：盘状，边缘 16 枚小钩
  blob(((88, 786), (130, 770), (200, 764), (270, 770), (312, 786), (322, 826), (296, 872), (250, 902), (214, 914), (200, 880), (186, 914), (150, 902), (104, 872), (78, 826)), fill: gyro, stroke: 2pt + rgb("#1e1e1e"))
  for k in range(15) {
    let a = (200 + k * 10) * 1deg
    let cx = 200 + calc.cos(a) * 112
    let cy = 812 - calc.sin(a) * 88
    // 内钩弧线 + 外钩
    curve(((cx - 8, cy - 6), (cx, cy + 10), (cx + 8, cy - 4)), stroke: 2pt + rgb("#1e1e1e"))
    ln((cx, cy), (cx, cy - 12), sw: 2pt)
    circ(cx, cy - 13, 3, fill: rgb("#3e3e3e"))
  }
  // 引线与标注
  let lab(x, y, txt, tx, ty, anchor: "west") = {
    ln((tx, ty), (if x > tx { x - 10 } else { x + 10 }, y), sw: 2pt)
    draw.line(P(x, y), P(x - 8, y - 6), P(x - 8, y + 6), close: true, fill: rgb("#1e1e1e"), stroke: none)
    T(x + (if anchor == "west" { 6 } else { -6 }), y, txt, size: 11pt, bold: true, anchor: anchor)
  }
  ln((246, 296), (330, 296), sw: 2pt)
  draw.line(P(338, 296), P(328, 290), P(328, 302), close: true, fill: rgb("#1e1e1e"))
  T(344, 296, [PRO], size: 11pt, bold: true, anchor: "west")
  ln((236, 386), (330, 386), sw: 2pt)
  draw.line(P(338, 386), P(328, 380), P(328, 392), close: true, fill: rgb("#1e1e1e"))
  T(344, 386, [M], size: 11pt, bold: true, anchor: "west")
  ln((286, 524), (330, 526), sw: 2pt)
  draw.line(P(338, 526), P(328, 520), P(328, 532), close: true, fill: rgb("#1e1e1e"))
  T(344, 526, [IN], size: 11pt, bold: true, anchor: "west")
  ln((226, 580), (330, 578), sw: 2pt)
  draw.line(P(338, 578), P(328, 572), P(328, 584), close: true, fill: rgb("#1e1e1e"))
  T(344, 578, [LA], size: 11pt, bold: true, anchor: "west")
  ln((254, 672), (330, 670), sw: 2pt)
  draw.line(P(338, 670), P(328, 664), P(328, 676), close: true, fill: rgb("#1e1e1e"))
  T(344, 670, [OV], size: 11pt, bold: true, anchor: "west")
  ln((274, 714), (330, 724), sw: 2pt)
  draw.line(P(338, 724), P(328, 718), P(328, 730), close: true, fill: rgb("#1e1e1e"))
  T(344, 724, [TE], size: 11pt, bold: true, anchor: "west")
  ln((252, 902), (330, 898), sw: 2pt)
  draw.line(P(338, 898), P(328, 892), P(328, 904), close: true, fill: rgb("#1e1e1e"))
  T(344, 898, [HK], size: 11pt, bold: true, anchor: "west")

  // ===================== 2. Dactylogyridae（左二） =====================
  // 体（前窄后宽）
  blob(((396, 292), (420, 284), (452, 288), (470, 304), (468, 360), (452, 440), (444, 520), (446, 600), (460, 680), (478, 740), (490, 800), (506, 860), (500, 900), (460, 920), (410, 918), (372, 900), (368, 860), (384, 800), (396, 740), (386, 680), (376, 600), (378, 520), (384, 440), (380, 360)), fill: gyro, stroke: 2pt + rgb("#1e1e1e"))
  // 头端四眼点
  for p in ((402, 322), (424, 318), (434, 334), (412, 340)) {
    circ(p.at(0), p.at(1), 4.6, fill: rgb("#1e1e1e"))
  }
  for p in ((410, 322), (438, 326)) {
    circ(p.at(0), p.at(1), 3.4, fill: none, stroke: 1.2pt + rgb("#1e1e1e"))
  }
  // 咽
  circ(430, 366, 22, fill: rgb("#e4d8b4"), stroke: 1.8pt + rgb("#1e1e1e"))
  circ(430, 366, 8, fill: rgb("#3e3e3e"))
  // 肠（深灰，环绕的卵黄/肠分支）
  blob(((408, 420), (444, 402), (470, 432), (474, 500), (456, 540), (428, 548), (404, 530), (392, 470)), fill: rgb("#8a8a8a"), stroke: 1.4pt + rgb("#2e2e2e"))
  blob(((414, 436), (440, 424), (458, 446), (460, 494), (444, 520), (424, 524), (408, 504), (402, 468)), fill: rgb("#b8b8b0"), stroke: none)
  // 精巢/卵巢（中部）
  blob(((414, 566), (444, 554), (472, 574), (476, 610), (452, 630), (422, 624), (406, 598)), fill: rgb("#c8c0a8"), stroke: 1.4pt + rgb("#3e3e3e"))
  ell(440, 640, 22, 16, fill: rgb("#e4d8bc"), stroke: 1.4pt + rgb("#3e3e3e"))
  // 两侧卵黄腺小细胞
  let vp = ()
  for k in range(11) {
    let yy = 470 + k * 30
    vp.push((410, yy))
    vp.push((462, yy + 8))
  }
  vitellaria(vp, r: 8)
  // 后吸器（底部，一对大锚钩 + 边缘小钩 + 横棒）
  blob(((382, 872), (420, 860), (462, 862), (500, 876), (508, 906), (476, 926), (436, 932), (398, 926), (370, 906)), fill: gyro, stroke: 1.8pt + rgb("#1e1e1e"))
  for p in ((408, 892, -10deg), (456, 892, 10deg)) {
    ell(p.at(0), p.at(1), 9, 20, fill: rgb("#4e4e4e"), stroke: 1.2pt + rgb("#1e1e1e"), angle: p.at(2))
    curve(((p.at(0) - 10, p.at(1) + 12), (p.at(0) - 16, p.at(1) + 26), (p.at(0) - 6, p.at(1) + 32)), stroke: 2pt + rgb("#1e1e1e"))
  }
  draw.line(P(392, 910), P(472, 910), stroke: 4pt + rgb("#8a8a8a"))
  for k in range(7) {
    circ(380 + k * 21, 926, 3.6, fill: rgb("#1e1e1e"))
  }
  // 褶皱线（体表）
  for k in range(5) {
    curve(((390 + k * 4, 680 + k * 22), (412, 690 + k * 22), (446, 684 + k * 22)), stroke: 1.1pt + rgb("#8a7a5a"))
  }

  // ===================== 3. Monocotylidae（左三） =====================
  // 体（椭圆形，宽阔）
  blob(((628, 300), (660, 282), (700, 286), (736, 306), (752, 380), (758, 480), (758, 580), (752, 680), (740, 740), (700, 760), (650, 758), (610, 740), (596, 680), (588, 580), (588, 480), (596, 380), (608, 326)), fill: gyro, stroke: 2pt + rgb("#1e1e1e"))
  // 口吸盘（前）
  circ(654, 318, 24, fill: rgb("#f0e8d2"), stroke: 1.8pt + rgb("#1e1e1e"))
  for k in range(10) {
    let a = (k * 36) * 1deg
    ln((654 + calc.cos(a) * 10, 318 + calc.sin(a) * 10), (654 + calc.cos(a) * 22, 318 + calc.sin(a) * 22), sw: 1pt, col: rgb("#5e5e5e"))
  }
  for p in ((598, 336), (606, 348), (612, 362), (620, 372)) {
    circ(p.at(0), p.at(1), 5, fill: rgb("#4e4e4e"))
  }
  // 咽（椭圆带横纹）
  ell(654, 362, 28, 22, fill: rgb("#e4d8b4"), stroke: 1.8pt + rgb("#1e1e1e"))
  for k in range(4) {
    draw.line(P(636, 354 + k * 6), P(672, 350 + k * 6), stroke: 1.2pt + rgb("#5e5e5e"))
  }
  // 肠道（粉色盘曲，中央）
  blob(((630, 404), (662, 390), (704, 398), (724, 436), (716, 490), (690, 520), (654, 528), (618, 510), (604, 468), (608, 430)), fill: rgb("#ead2c4"), stroke: 1.6pt + rgb("#5e4e42"))
  blob(((640, 430), (664, 420), (690, 430), (696, 470), (676, 500), (650, 502), (630, 480), (626, 452)), fill: rgb("#d8b8a8"), stroke: 1.2pt + rgb("#5e4e42"))
  curve(((660, 440), (680, 460), (664, 486), (648, 470), (660, 452)), stroke: 1.4pt + rgb("#5e4e42"))
  // 生殖孔区结构
  blob(((620, 540), (650, 528), (690, 536), (712, 562), (700, 590), (662, 600), (620, 590), (602, 566)), fill: rgb("#e8dcc0"), stroke: 1.4pt + rgb("#3e3e3e"))
  for k in range(8) {
    circ(618 + k * 11, 576 + calc.rem(k * 7, 10) - 4, 5, fill: rgb("#f2ead8"), stroke: 0.9pt + rgb("#5e5e5e"))
  }
  // 卵（含螺旋幼虫）
  blob(((640, 636), (668, 620), (700, 628), (716, 660), (712, 714), (682, 742), (646, 740), (620, 710), (616, 670)), fill: rgb("#e8dcc0"), stroke: 1.6pt + rgb("#3e3e3e"))
  curve(((668, 646), (692, 668), (680, 698), (656, 690), (650, 670), (668, 660), (684, 674), (674, 688)), stroke: 2pt + rgb("#3e3e3e"))
  // 卵黄腺（沿体侧两列）
  let vp2 = ()
  for k in range(10) {
    vp2.push((606 + calc.rem(k, 2) * 4, 430 + k * 26))
    vp2.push((716 - calc.rem(k, 2) * 2, 430 + k * 26))
  }
  vitellaria(vp2, r: 8, fill: rgb("#d0c0b0"))
  // 后吸器（大圆盘，放射状隔室 + 4 枚中央钩）
  circ(668, 862, 96, fill: rgb("#ece0c4"), stroke: 2.2pt + rgb("#1e1e1e"))
  for k in range(14) {
    let a = (k * 360 / 14) * calc.pi / 180
    ln((668 + calc.cos(a) * 46, 862 + calc.sin(a) * 46), (668 + calc.cos(a) * 92, 862 + calc.sin(a) * 92), sw: 1.4pt, col: rgb("#3e3e3e"))
    curve(((668 + calc.cos(a) * 90, 862 + calc.sin(a) * 90), (668 + calc.cos(a + 0.12) * 100, 862 + calc.sin(a + 0.12) * 100), (668 + calc.cos(a + 0.24) * 88, 862 + calc.sin(a + 0.24) * 88)), stroke: 1.6pt + rgb("#1e1e1e"))
  }
  circ(668, 862, 46, fill: rgb("#f6efd8"), stroke: 1.6pt + rgb("#3e3e3e"))
  for p in ((644, 842, -30deg), (690, 842, 30deg), (644, 886, 30deg), (690, 886, -30deg)) {
    ell(p.at(0), p.at(1), 9, 17, fill: rgb("#4e4e4e"), stroke: 1pt + rgb("#1e1e1e"), angle: p.at(2))
  }
  // 标注 VI
  ln((706, 368), (736, 336), sw: 2pt)
  draw.line(P(744, 334), P(730, 334), P(736, 346), close: true, fill: rgb("#1e1e1e"))
  T(748, 330, [VI], size: 10pt, bold: true, anchor: "west")
  // 比例尺 OH
  draw.line(P(530, 976), P(650, 976), stroke: 4pt + rgb("#1e1e1e"))
  draw.line(P(530, 964), P(530, 988), stroke: 3pt + rgb("#1e1e1e"))
  draw.line(P(650, 964), P(650, 988), stroke: 3pt + rgb("#1e1e1e"))
  T(590, 998, [OH], size: 10.5pt)

  // ===================== 4. Polystomatidae（右一） =====================
  let polyc = rgb("#f2e6d6")
  blob(((862, 320), (900, 292), (950, 286), (996, 304), (1012, 380), (1018, 480), (1016, 580), (1006, 660), (990, 720), (958, 760), (910, 760), (870, 720), (850, 660), (840, 580), (838, 480), (846, 380)), fill: polyc, stroke: 2pt + rgb("#1e1e1e"))
  // 口吸盘
  circ(926, 322, 26, fill: rgb("#f6efd8"), stroke: 1.8pt + rgb("#1e1e1e"))
  circ(926, 322, 12, fill: rgb("#d8ccb0"), stroke: 1pt + rgb("#3e3e3e"))
  // 咽
  blob(((900, 346), (926, 338), (954, 346), (960, 378), (942, 400), (912, 400), (894, 378)), fill: rgb("#e4d8b4"), stroke: 1.8pt + rgb("#1e1e1e"))
  for k in range(4) {
    draw.line(P(902, 356 + k * 9), P(952, 352 + k * 9), stroke: 1.2pt + rgb("#5e5e5e"))
  }
  // 肠（灰蓝，分叶）
  blob(((876, 420), (910, 400), (950, 402), (984, 430), (996, 500), (990, 570), (966, 610), (936, 590), (922, 640), (896, 652), (870, 620), (860, 540), (858, 470)), fill: rgb("#b8c0c8"), stroke: 1.6pt + rgb("#3e3e3e"))
  // 生殖结构（含 3 枚深色钩状小体）
  blob(((898, 630), (930, 616), (964, 630), (976, 664), (958, 690), (920, 692), (894, 670)), fill: rgb("#e8dcc0"), stroke: 1.4pt + rgb("#3e3e3e"))
  for p in ((914, 652, -40deg), (940, 646, 0deg), (952, 668, 50deg)) {
    ell(p.at(0), p.at(1), 8, 14, fill: rgb("#2e2e2e"), angle: p.at(2))
  }
  // 卵（含 3 个小卵）
  ell(958, 722, 26, 28, fill: rgb("#ece0c8"), stroke: 1.4pt + rgb("#3e3e3e"))
  circ(946, 714, 8, fill: rgb("#d8c8a8"), stroke: 1pt + rgb("#3e3e3e"))
  circ(962, 708, 8, fill: rgb("#d8c8a8"), stroke: 1pt + rgb("#3e3e3e"))
  circ(956, 730, 8, fill: rgb("#d8c8a8"), stroke: 1pt + rgb("#3e3e3e"))
  // 卵黄腺
  let vp3 = ()
  for k in range(12) {
    vp3.push((858, 420 + k * 24))
    vp3.push((992 - calc.rem(k, 2) * 8, 420 + k * 24))
  }
  vitellaria(vp3, r: 8, fill: rgb("#d8c8b8"))
  // 后吸器：6 个圆形吸盘（两侧 4 + 中央 2）
  for p in ((852, 822), (852, 884), (890, 944), (1000, 822), (1000, 884), (962, 944)) {
    sucker(p.at(0), p.at(1), 32, fill: rgb("#ece0c4"))
  }
  circ(926, 866, 30, fill: rgb("#ece0c4"), stroke: 1.8pt + rgb("#1e1e1e"))
  circ(926, 866, 18, fill: rgb("#f6efd8"), stroke: 1.2pt + rgb("#3e3e3e"))
  circ(926, 866, 8, fill: rgb("#3e3e3e"))
  for p in ((900, 890, -30deg), (952, 890, 30deg)) {
    ell(p.at(0), p.at(1), 7, 16, fill: rgb("#3e3e3e"), angle: p.at(2))
  }

  // ===================== 5. Diclidophoridae（右二） =====================
  let dic = rgb("#f2e6d6")
  // 体（细长，前部有头器，后部渐细）
  blob(((1076, 296), (1096, 282), (1124, 282), (1140, 296), (1146, 360), (1152, 440), (1158, 520), (1166, 600), (1178, 680), (1198, 750), (1222, 810), (1210, 900), (1200, 930), (1140, 930), (1104, 910), (1090, 860), (1096, 800), (1104, 740), (1108, 680), (1104, 600), (1092, 520), (1082, 440), (1072, 360)), fill: dic, stroke: 2pt + rgb("#1e1e1e"))
  // 口吸盘 + 咽
  circ(1104, 318, 20, fill: rgb("#f6efd8"), stroke: 1.6pt + rgb("#1e1e1e"))
  circ(1104, 318, 8, fill: rgb("#3e3e3e"))
  ell(1104, 356, 24, 20, fill: rgb("#e4d8b4"), stroke: 1.6pt + rgb("#1e1e1e"))
  for k in range(3) {
    draw.line(P(1088, 350 + k * 7), P(1120, 346 + k * 7), stroke: 1.2pt + rgb("#5e5e5e"))
  }
  // 肠（两条侧枝，边缘有泡状细胞）
  blob(((1096, 392), (1124, 384), (1142, 402), (1148, 480), (1148, 560), (1146, 640), (1128, 646), (1112, 632), (1106, 560), (1096, 480), (1086, 412)), fill: rgb("#e4d8c0"), stroke: 1.4pt + rgb("#3e3e3e"))
  blob(((1098, 400), (1122, 394), (1134, 412), (1138, 480), (1138, 560), (1132, 628), (1120, 620), (1112, 560), (1104, 480), (1094, 412)), fill: rgb("#c8c0b0"), stroke: none)
  // 卵黄腺（体侧颗粒列）
  let vp4 = ()
  for k in range(16) {
    vp4.push((1076 + calc.rem(k, 3) * 3, 400 + k * 24))
    vp4.push((1150 + calc.rem(k, 2) * 4, 410 + k * 24))
  }
  vitellaria(vp4, r: 7, fill: rgb("#d8c8b8"))
  // 8 个夹器（4 对，沿体后半部两侧成列）
  for row in range(4) {
    let yy = 716 + row * 52
    clamp(1082 + row * 6, yy, 26, 20, ang: -16deg)
    clamp(1160 + row * 10, yy + 8, 30, 22, ang: 14deg)
  }
  // 生殖孔区
  blob(((1120, 660), (1150, 650), (1180, 666), (1184, 692), (1160, 704), (1128, 698), (1112, 680)), fill: rgb("#e8dcc0"), stroke: 1.4pt + rgb("#3e3e3e"))
  // 体表横皱
  for k in range(6) {
    curve(((1086, 440 + k * 36), (1110, 446 + k * 36), (1140, 442 + k * 36)), stroke: 1pt + rgb("#b8a888"))
  }

  // ===================== 6. Hexabastomidae（右三） =====================
  let hex = rgb("#f2e6d6")
  blob(((1340, 360), (1362, 300), (1400, 290), (1438, 300), (1460, 340), (1472, 400), (1474, 470), (1468, 540), (1456, 600), (1440, 650), (1420, 690), (1400, 700), (1380, 690), (1368, 650), (1362, 600), (1340, 540), (1326, 470), (1328, 400)), fill: hex, stroke: 2pt + rgb("#1e1e1e"))
  // 口吸盘（前）
  circ(1402, 324, 22, fill: rgb("#f6efd8"), stroke: 1.6pt + rgb("#1e1e1e"))
  circ(1402, 324, 9, fill: rgb("#3e3e3e"))
  // 咽
  ell(1402, 372, 26, 18, fill: rgb("#e4d8b4"), stroke: 1.6pt + rgb("#1e1e1e"))
  for k in range(3) {
    draw.line(P(1382, 366 + k * 6), P(1422, 362 + k * 6), stroke: 1.2pt + rgb("#5e5e5e"))
  }
  // 肠（带细胞的纵管）
  blob(((1380, 404), (1400, 396), (1424, 404), (1428, 480), (1424, 560), (1408, 610), (1390, 610), (1376, 560), (1372, 480)), fill: rgb("#d8ccb8"), stroke: 1.4pt + rgb("#3e3e3e"))
  for row in range(9) {
    for col in range(2) {
      circ(1386 + col * 22 + calc.rem(row, 2) * 4, 420 + row * 20, 7, fill: rgb("#efe6d2"), stroke: 0.9pt + rgb("#5e5e5e"))
    }
  }
  // 体侧卵黄腺
  let vp5 = ()
  for k in range(11) {
    vp5.push((1346 + calc.rem(k, 2) * 3, 400 + k * 22))
    vp5.push((1448 - calc.rem(k, 2) * 3, 404 + k * 22))
  }
  vitellaria(vp5, r: 6.6, fill: rgb("#e0d0c0"))
  // 成簇的深色卵（中央偏下）
  for k in range(30) {
    let xx = 1362 + calc.rem(k * 37, 70)
    let yy = 664 + calc.rem(k * 53, 74)
    circ(xx, yy, 4.2, fill: rgb("#2e2e2e"))
  }
  // 后吸器（细柄 + 6 个夹器 2 列 × 3）
  blob(((1392, 700), (1428, 700), (1434, 760), (1452, 800), (1478, 840), (1482, 900), (1450, 930), (1400, 930), (1372, 900), (1376, 840), (1396, 800), (1392, 760)), fill: hex, stroke: 1.8pt + rgb("#1e1e1e"))
  for row in range(3) {
    clamp(1406, 824 + row * 34, 20, 15, ang: -8deg)
    clamp(1452, 826 + row * 34, 20, 15, ang: 8deg)
  }
})
