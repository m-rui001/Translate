// =====================================================================
// 图 10.10 —— Fe-25Cr-1N 与 Fe-18Cr-14Ni 的疲劳寿命及裂纹扩展微观形貌
// 原图：figures/fig_10_10.png（974×659）
// (a)(b) 失效循环次数与应力强度因子范围散点图；(c)(d)(e) SEM/TEM 微观形貌示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 974
#let H = 659
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "en")

#let yellow = rgb("#e8d21a")

// 对数横轴刻度：下界 1×10^3，右界 1×10^8
#let xlog(n) = 55 + 70.6 * calc.log(n / 1000, base: 10)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧 (a) 散点图 =================
  let axw = 0.6pt
  rect(55, 20, 408, 261, fill: none, stroke: black + axw)
  let yA(v) = 261 - v / 700 * 241
  // y 刻度
  for i in range(0, 8) {
    let v = i * 100
    let y = yA(v)
    draw.line(P(55, y), P(61, y), stroke: black + 0.5pt)
    txt(51, y, str(v), size: 6pt, anchor: "east")
  }
  for i in range(1, 35) {
    let v = i * 20
    if calc.rem(v, 100) != 0 {
      draw.line(P(55, yA(v)), P(58, yA(v)), stroke: black + 0.4pt)
    }
  }
  // x 刻度（十进位 + 对数次刻度）
  for dec in range(3, 9) {
    let x = xlog(calc.pow(10, dec))
    draw.line(P(x, 261), P(x, 267), stroke: black + 0.5pt)
  }
  for dec in range(3, 8) {
    for m in range(2, 10) {
      let x = xlog(m * calc.pow(10, dec))
      draw.line(P(x, 261), P(x, 264), stroke: black + 0.4pt)
    }
  }
  // 横轴刻度文字（1×10^3 … 1×10^8）
  for dec in range(3, 9) {
    txt(xlog(calc.pow(10, dec)), 277, [$1 times 10^#dec$], size: 5.6pt)
  }
  txt(231, 296, [失效循环数], size: 6.5pt, weight: "bold")

  // 数据点：实心菱形 = Fe-25Cr-1N
  let diamond(cx, cy, s: 6) = {
    draw.line(P(cx, cy - s), P(cx + s, cy), P(cx, cy + s), P(cx - s, cy), close: true, fill: black, stroke: none)
  }
  let square(cx, cy, s: 6) = {
    draw.rect(P(cx - s, cy - s), P(cx + s, cy + s), fill: white, stroke: black + 0.8pt)
  }
  for (cx, cy) in ((168, 71), (206, 106), (224, 123), (288, 140), (304, 147), (318, 151), (345, 155), (356, 157), (372, 157)) {
    diamond(cx, cy)
  }
  // 最右端箭头（run-out 指示）
  arrow((373, 157), (392, 157), stroke: black + 0.8pt, head: 8, wing: 4)
  for (cx, cy) in ((145, 162), (173, 185), (199, 198), (244, 219), (268, 225)) {
    square(cx, cy)
  }
  square(357, 221)
  square(367, 226)
  arrow((368, 224), (395, 224), stroke: black + 0.8pt, head: 8, wing: 4)

  // Run out 图例框
  rect(87, 205, 168, 244, fill: white, stroke: black + 0.6pt)
  txt(115, 216, [未断], size: 6.5pt)
  arrow((97, 233), (156, 233), stroke: black + 0.5pt, head: 7, wing: 3.5)
  txt(68, 36, [(a)], size: 8.5pt, weight: "bold")

  // ================= 左侧 (b) 散点图 =================
  rect(56, 328, 410, 587, fill: none, stroke: black + axw)
  let yB(v) = 587 - v / 0.6 * 259
  for v in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    let y = yB(v)
    draw.line(P(56, y), P(62, y), stroke: black + 0.5pt)
    txt(51, y, str(v), size: 6pt, anchor: "east")
  }
  for v in range(1, 60) {
    let val = v * 0.01
    if calc.rem(v, 10) != 0 {
      draw.line(P(56, yB(val)), P(59, yB(val)), stroke: black + 0.4pt)
    }
  }
  for dec in range(3, 9) {
    let x = xlog(calc.pow(10, dec))
    draw.line(P(x, 587), P(x, 593), stroke: black + 0.5pt)
  }
  for dec in range(3, 8) {
    for m in range(2, 10) {
      let x = xlog(m * calc.pow(10, dec))
      draw.line(P(x, 587), P(x, 590), stroke: black + 0.4pt)
    }
  }
  for dec in range(3, 9) {
    txt(xlog(calc.pow(10, dec)), 603, [$1 times 10^#dec$], size: 5.6pt)
  }
  txt(232, 622, [失效循环数], size: 6.5pt, weight: "bold")

  // Fe-25Cr-1N（实心菱形）
  for (cx, cy) in ((165, 390), (207, 425), (225, 443), (289, 461), (305, 468), (320, 472), (351, 477), (365, 477)) {
    diamond(cx, cy, s: 5.5)
  }
  arrow((366, 477), (393, 477), stroke: black + 0.8pt, head: 8, wing: 4)
  // Fe-18Cr-14Ni（空心方块）
  for (cx, cy) in ((140, 350), (172, 385), (214, 427), (261, 466), (282, 483), (354, 501), (365, 505)) {
    square(cx, cy, s: 5.5)
  }
  arrow((366, 503), (393, 503), stroke: black + 0.8pt, head: 8, wing: 4)
  // 图例
  diamond(289, 363, s: 5.5)
  txt(330, 363, [Fe-25Cr-1N], size: 6.5pt, anchor: "west")
  square(289, 388, s: 5.5)
  txt(330, 388, [Fe-18Cr-14Ni], size: 6.5pt, anchor: "west")
  // Run out 图例框
  rect(88, 505, 172, 545, fill: white, stroke: black + 0.6pt)
  txt(118, 517, [未断], size: 6.5pt)
  arrow((97, 534), (158, 534), stroke: black + 0.5pt, head: 7, wing: 3.5)
  txt(71, 346, [(b)], size: 8.5pt, weight: "bold")

  // ================= 右侧 (c) 形貌示意 =================
  rect(438, 20, 950, 388, fill: rgb("#8a8a8a"), stroke: black + 0.8pt)
  // 左上暗带（多滑移迹线）
  ln(((439, 21), (700, 21), (690, 96), (560, 180), (439, 240)), fill: rgb("#3c3c3c"), stroke: none)
  ln(((439, 120), (520, 60), (560, 150), (439, 220)), fill: rgb("#2c2c2c"), stroke: none)
  // 右侧亮区
  ln(((700, 21), (949, 21), (949, 130), (840, 180), (760, 120)), fill: rgb("#c6c6c6"), stroke: none)
  ln(((690, 96), (760, 120), (840, 180), (949, 130), (949, 280), (800, 300)), fill: rgb("#b0b0b0"), stroke: none)
  // 中部过渡灰带与条纹
  ln(((600, 200), (700, 130), (820, 210), (900, 330), (640, 330)), fill: rgb("#9c9c9c"), stroke: none)
  // 裂纹（深色楔形，自上向下）
  ln(((786, 21), (800, 21), (792, 95), (783, 130), (776, 95)), fill: rgb("#1e1e1e"), stroke: none)
  txt(790, 80, [裂纹], size: 7pt, fill: white, rot: 90deg)
  // 黄色虚线 (111) 迹线与标注
  draw.line(P(630, 95), P(693, 140), stroke: (paint: yellow, thickness: 1.3pt, dash: "dashed"))
  txt(662, 108, [(111)], size: 11pt, fill: yellow, rot: -32deg)
  draw.line(P(664, 200), P(707, 268), stroke: (paint: yellow, thickness: 1.3pt, dash: "dashed"))
  txt(686, 240, [(111)], size: 11pt, fill: yellow, rot: -56deg)
  // (d)(e) 放大区域虚线框
  draw.line(P(447, 29), P(600, 29), P(600, 196), P(447, 196), close: true, stroke: (paint: yellow, thickness: 1.1pt, dash: "dashed"))
  draw.line(P(447, 200), P(593, 200), P(593, 320), P(447, 320), close: true, stroke: (paint: yellow, thickness: 1.1pt, dash: "dashed"))
  txt(620, 46, [(d)], size: 11pt, fill: white, weight: "bold")
  rect(903, 26, 940, 50, fill: white, stroke: none)
  txt(921, 38, [(c)], size: 11pt, weight: "bold")
  txt(476, 355, [0 MPa], size: 9.5pt, fill: yellow)
  txt(603, 310, [Fig. 11], size: 9pt, fill: yellow)
  // 加载方向箭头（双向）
  draw.line(P(786, 351), P(878, 351), stroke: (paint: yellow, thickness: 1.6pt))
  draw.line(P(896, 351), P(884, 346), P(884, 356), close: true, fill: yellow, stroke: none)
  draw.line(P(766, 351), P(778, 346), P(778, 356), close: true, fill: yellow, stroke: none)
  txt(838, 371, [加载方向], size: 9.5pt, fill: yellow)
  // 比例尺框
  rect(441, 351, 552, 384, fill: white, stroke: black + 0.6pt)
  txt(497, 363, [400 nm], size: 8pt, weight: "bold")
  draw.line(P(454, 379), P(542, 379), stroke: black + 1.4pt)

  // ================= 右下左 (d) 形貌示意 =================
  rect(438, 398, 672, 645, fill: rgb("#9a9a9a"), stroke: black + 0.8pt)
  // 斜向亮带
  ln(((439, 470), (672, 420), (672, 455), (439, 520)), fill: rgb("#c4c4c4"), stroke: none)
  ln(((439, 540), (672, 470), (672, 500), (439, 580)), fill: rgb("#b6b6b6"), stroke: none)
  ln(((439, 600), (672, 530), (672, 570), (500, 645), (439, 645)), fill: rgb("#adadad"), stroke: none)
  // (e) 放大框
  draw.line(P(490, 510), P(576, 510), P(576, 590), P(490, 590), close: true, stroke: (paint: yellow, thickness: 1.1pt, dash: "dashed"))
  txt(556, 498, [(e)], size: 10pt, fill: yellow)
  txt(638, 596, [330 MPa], size: 9pt, fill: yellow)
  txt(455, 411, [(d)], size: 11pt, fill: white, weight: "bold")
  rect(573, 612, 663, 642, fill: white, stroke: black + 0.6pt)
  txt(618, 622, [400 nm], size: 8pt, weight: "bold")
  draw.line(P(582, 638), P(654, 638), stroke: black + 1.4pt)

  // ================= 右下右 (e) 形貌示意 =================
  rect(678, 398, 950, 645, fill: rgb("#4a4a4a"), stroke: black + 0.8pt)
  // 斜向亮带（纳米尺度滑移带）
  for i in range(12) {
    let t = i / 11
    let x0 = 690 + t * 100
    let y0 = 640 - t * 190
    let w = 8 + 5 * calc.sin(t * 3.14)
    ln(((x0, y0), (x0 + w, y0 - 4), (x0 + w + 120, y0 - 190), (x0 + 120, y0 - 186)), fill: rgb("#9a9a9a").lighten(calc.sin(t * 3.14) * 20%), stroke: none)
  }
  for i in range(25) {
    let cx = 690 + i * 10.5
    let cy = 630 - i * 8.2
    circ(cx, cy, 2.2, fill: rgb("#777777"))
  }
  txt(692, 411, [(e)], size: 11pt, fill: white, weight: "bold")
  rect(867, 612, 948, 642, fill: white, stroke: black + 0.6pt)
  txt(907, 622, [100 nm], size: 8pt, weight: "bold")
  draw.line(P(876, 638), P(938, 638), stroke: black + 1.4pt)
})
