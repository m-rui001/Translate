// =====================================================================
// 图 13.33 —— 两次底坡突变明渠的能量图（含临界点、水跃与回水曲线）
// 原图：figures/fig13.33.png（1157×779）
// 红点划线为 EGL，蓝线为自由液面，绿色为各流态分区标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1157
#let H = 779
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#1a8a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)
#let dash-pat = (7pt, 5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 竖向分区虚线
  for (xx, y0, y1) in ((148, 55, 650), (478, 40, 650), (540, 45, 650),
      (672, 45, 650), (740, 45, 650), (900, 45, 650)) {
    draw.line(P(xx, y0), P(xx, y1), stroke: st(ink, 1.5pt, dash: dash-pat))
  }

  // 河床与填充
  draw.line(P(25, 330), P(495, 330), stroke: st(ink, 1.8pt))
  draw.line(P(495, 330), P(900, 600), stroke: st(ink, 1.8pt))
  draw.line(P(900, 600), P(1120, 600), stroke: st(ink, 1.8pt))
  for x in range(35, 490, step: 26) {
    draw.line(P(x, 330), P(x + 16, 365), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, 365), P(x + 26, 330), stroke: st(ink, 1.1pt))
  }
  for i in range(0, 15) {
    let x = 505 + i * 27
    let yb = 330 + (x - 495) * 270 / 405
    draw.line(P(x, yb), P(x + 14, yb + 34), stroke: st(ink, 1.2pt))
    draw.line(P(x + 8, yb + 34), P(x + 22, yb), stroke: st(ink, 1.1pt))
  }
  for x in range(910, 1110, step: 26) {
    draw.line(P(x, 600), P(x + 16, 635), stroke: st(ink, 1.2pt))
    draw.line(P(x + 10, 635), P(x + 26, 600), stroke: st(ink, 1.1pt))
  }

  // EGL（红色点划线）
  draw.line(P(10, 80), P(1130, 330), stroke: st(red, 1.6pt, dash: ddot))
  // H_min 段（红线局部水平）
  draw.line(P(478, 140), P(600, 160), stroke: st(red, 1.5pt, dash: (5pt, 3pt)))

  // 自由液面（蓝色）
  draw.catmull(P(10, 190), P(148, 196), P(300, 228), P(478, 275),
    stroke: st(wblue, 2.0pt))
  draw.catmull(P(478, 275), P(500, 300), P(540, 332), P(600, 365), P(672, 400),
    stroke: st(wblue, 2.0pt))
  draw.line(P(672, 400), P(1130, 435), stroke: st(wblue, 2.0pt))
  // 水跃滚波
  draw.catmull(P(680, 385), P(700, 360), P(725, 365), P(735, 395),
    stroke: st(wblue, 1.6pt))
  draw.catmull(P(690, 400), P(715, 375), P(745, 382), P(755, 405),
    stroke: st(wblue, 1.6pt))
  // 水位符号
  draw.line(P(238, 182), P(258, 204), stroke: st(wblue, 1.4pt))
  draw.line(P(278, 182), P(258, 204), stroke: st(wblue, 1.4pt))
  draw.line(P(238, 182), P(278, 182), stroke: st(wblue, 1.4pt))
  draw.line(P(242, 211), P(274, 211), stroke: st(wblue, 1.4pt))
  draw.line(P(248, 217), P(268, 217), stroke: st(wblue, 1.4pt))

  // 红色文字标注
  txt(55, 24, [$J_E = J_B$], size: 9pt, fill: red)
  txt(75, 132, [1.045m], size: 13pt, fill: red)
  txt(350, 24, [$J_E > J_B$], size: 9pt, fill: red)
  txt(500, 24, [$J_E < J_B$], size: 9pt, fill: red)
  txt(612, 24, [$J_E = J_B$], size: 9pt, fill: red)
  txt(706, 26, [$Δ e_"HJ"$], size: 10pt, fill: red)
  txt(852, 24, [$J_E > J_B$], size: 9pt, fill: red)
  txt(1000, 24, [$J_E = J_B$], size: 9pt, fill: red)
  txt(509, 104, [$H_"min"$], size: 10pt, fill: red)
  txt(606, 170, [1.023m], size: 13pt, fill: red)
  txt(810, 300, [0.935m], size: 11pt, fill: red)
  txt(955, 350, [1.045m], size: 11pt, fill: red)
  txt(1080, 345, [1.045m], size: 11pt, fill: red)

  // 蓝色文字标注
  txt(80, 228, [0.955m], size: 11pt, fill: wblue)
  txt(509, 276, [$v_c$], size: 11pt, fill: wblue)
  txt(610, 318, [0.348m], size: 11pt, fill: wblue)
  txt(646, 408, [$y_l$], size: 11pt, fill: wblue)
  txt(818, 375, [0.810m], size: 11pt, fill: wblue)
  txt(765, 438, [$y_r$], size: 11pt, fill: wblue)
  txt(950, 398, [0.955m], size: 11pt, fill: wblue)
  txt(1070, 398, [0.955m], size: 11pt, fill: wblue)

  // 绿色分区标注
  txt(75, 692, [NC], size: 11pt, fill: green)
  txt(300, 658, [亚临界 /], size: 10pt, fill: green)
  txt(300, 690, [加速], size: 10pt, fill: green)
  txt(480, 658, [临界], size: 10pt, fill: green)
  txt(480, 690, [条件], size: 10pt, fill: green)
  txt(610, 692, [NC], size: 11pt, fill: green)
  txt(700, 692, [HJ], size: 11pt, fill: green)
  txt(830, 674, [壅水], size: 10pt, fill: green)
  txt(1040, 692, [NC], size: 11pt, fill: green)
})
