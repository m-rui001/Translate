// =====================================================================
// 图 7.13 —— 曲面上的静水压力：load + buoyancy = 底面合力（base point line）
// 原图：figures/fig7.13.png（1096×271）
// 四幅子图依次为：曲面总压力（绿）、load（蓝三角形）、buoyancy（绿上浮力）、
// 合成后的 base point line 与残存压力区域（绿/红）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1096
#let H = 271
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let green = rgb("#109020")
#let red = rgb("#e02020")
#let fillg = rgb("#25b02a")
#let fillr = rgb("#f02020")

#let wtri(x, y) = {
  draw.line(P(x - 11, y - 10), P(x + 11, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.0pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.0pt))
}

// 凸曲面（黑色粗线）：自 (x0,y0) 向下凸出到左侧再回收
#let wall(x0, y0, y1) = {
  curve(((x0 + 35, y0), (x0 + 10, y0 + 20), (x0 - 15, y0 + 55), (x0 - 20, y0 + 85),
    (x0 - 10, y0 + 115), (x0 + 5, y0 + 140), (x0 + 20, y1)), stroke: st(ink, 2.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 子图 1：曲面总压力 =================
  draw.line(P(0, 18), P(225, 18), stroke: st(blue, 2.0pt))
  wtri(30, 18)
  wall(205, 20, 200)
  // 绿色包络线与压力箭头
  curve(((125, 52), (85, 88), (64, 130), (82, 172), (122, 195)), stroke: st(green, 3.0pt))
  for (yy, xa, xb) in ((62, 105, 152), (95, 88, 148), (130, 82, 148), (165, 88, 155), (188, 104, 160)) {
    draw.line(P(xa, yy), P(xb, yy), stroke: st(green, 2.4pt),
      mark: (end: "triangle", scale: 0.9, fill: green))
  }
  // 底部径向线
  draw.line(P(128, 228), P(120, 195), stroke: st(green, 2.0pt))
  draw.line(P(128, 228), P(80, 168), stroke: st(green, 2.0pt))
  draw.line(P(128, 228), P(120, 55), stroke: st(green, 2.0pt))

  // ================= 子图 2：load =================
  draw.line(P(228, 18), P(345, 18), stroke: st(blue, 2.0pt))
  wtri(258, 18)
  // 蓝色三角形
  draw.line(P(245, 195), P(338, 35), P(338, 195), close: true, stroke: st(blue, 2.4pt))
  for yy in (62, 92, 122, 152, 180) {
    let xa = 245 + (338 - 245) * (195 - yy) / 160
    draw.line(P(xa, yy), P(336, yy), stroke: st(blue, 2.2pt),
      mark: (end: "triangle", scale: 0.85, fill: blue))
  }
  txt(310, 232, [荷载], size: 20pt, fill: red)

  // 加号
  txt(460, 115, [+], size: 30pt)

  // ================= 子图 3：buoyancy =================
  draw.line(P(548, 18), P(760, 18), stroke: st(blue, 2.0pt))
  wtri(575, 18)
  // 绿色填充区域（竖向）
  draw.line(P(690, 22), P(720, 22), P(712, 110), P(722, 190), P(700, 195), P(690, 22),
    close: true, fill: fillg, stroke: st(green, 2.4pt))
  wall(775, 20, 200)
  // 向上浮力箭头
  draw.line(P(704, 190), P(704, 45), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(648, 232, [浮力], size: 20pt, fill: green)

  // 等号
  txt(800, 115, [=], size: 30pt)

  // ================= 子图 4：合成结果 =================
  draw.line(P(860, 15), P(1030, 15), stroke: st(blue, 2.0pt))
  wtri(885, 15)
  wall(1015, 20, 200)
  // 绿色压力区域（曲面与竖直线之间）
  draw.line(P(1005, 45), P(1008, 105), P(985, 140), P(978, 175), P(1000, 198),
    P(1008, 198), P(1008, 45), close: true, fill: fillg, stroke: st(green, 2.2pt))
  // 顶部红色小三角
  draw.line(P(1005, 20), P(1012, 20), P(1012, 48), close: true, fill: fillr, stroke: st(red, 1.2pt))
  // 向上箭头
  draw.line(P(1005, 185), P(1005, 95), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  // 竖向虚线（base point line）
  draw.line(P(1005, 15), P(1005, 205), stroke: st(ink, 1.8pt, dash: (4pt, 3pt)))
  // 基础底线
  draw.line(P(850, 205), P(1096, 205), stroke: st(ink, 2.4pt))
  // 蓝色三角形（线性压强）
  draw.line(P(855, 205), P(920, 45), P(920, 205), close: true, stroke: st(blue, 2.4pt))
  for yy in (65, 95, 125, 155, 185) {
    let xa = 855 + (920 - 855) * (205 - yy) / 160
    draw.line(P(xa, yy), P(918, yy), stroke: st(blue, 2.2pt),
      mark: (end: "triangle", scale: 0.85, fill: blue))
  }
  txt(940, 235, [基点线], size: 20pt)
})
