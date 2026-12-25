// =====================================================================
// 图 8.6 —— 虹吸管（钟形曲线）压力分布与能量线 p/ρg、z、v²/(2g)
// 原图：figures/fig8.6.png（699×648）
// 左槽水面 1.5 m，右槽水面 1.0 m；EGL（红点划线）与 HGL（绿虚线）标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 699
#let H = 648
#let k = kit(W, H, wcm: 12.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#d62728")
#let green = rgb("#1a9c3a")

#let wtri(x, y) = {
  draw.line(P(x - 15, y - 4), P(x + 15, y - 4), P(x, y + 16), close: true,
    stroke: st(blue, 2.0pt))
  draw.line(P(x - 10, y + 24), P(x + 10, y + 24), stroke: st(blue, 2.0pt))
  draw.line(P(x - 10, y + 22), P(x - 20, y + 22), stroke: st(blue, 2.0pt))
  draw.line(P(x + 10, y + 22), P(x + 20, y + 22), stroke: st(blue, 2.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 钟形虹吸管曲线 ============
  curve(((150, 520), (200, 380), (260, 220), (330, 90), (400, 30), (440, 20),
    (480, 45), (530, 110), (590, 220), (650, 370), (700, 500), (735, 560)),
    stroke: st(ink, 3.0pt))

  // 中央竖线（p/ρg 基准）
  draw.line(P(445, 35), P(445, 640), stroke: st(ink, 2.4pt))
  draw.line(P(435, 35), P(455, 22), stroke: st(ink, 2.4pt))
  draw.line(P(445, 25), P(445, 52), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  txt(400, 285, [$p \/ rho g$], size: 26pt)

  // z 尺寸线
  draw.line(P(525, 95), P(525, 620), stroke: st(ink, 2.4pt))
  draw.line(P(515, 105), P(535, 85), stroke: st(ink, 2.4pt))
  draw.line(P(515, 590), P(535, 570), stroke: st(ink, 2.4pt))
  txt(548, 395, [$z$], size: 20pt)

  // ============ 左水槽（1.5 m） ============
  draw.line(P(28, 455), P(28, 570), stroke: st(ink, 2.6pt))
  draw.line(P(28, 570), P(280, 570), stroke: st(ink, 2.6pt))
  draw.line(P(278, 430), P(278, 570), stroke: st(ink, 2.6pt))
  // 水面/EGL/HGL
  draw.line(P(10, 462), P(620, 462), stroke: st(blue, 2.2pt))
  draw.line(P(10, 462), P(620, 462), stroke: st(green, 2.2pt, dash: (8pt, 5pt)))
  draw.line(P(10, 462), P(620, 462), stroke: st(red, 2.2pt, dash: (8pt, 4pt, 1.5pt, 4pt)))
  wtri(150, 452)
  txt(92, 450, [1.5m], size: 19pt)
  draw.circle(P(215, 475), radius: 15 * u, stroke: st(ink, 2.0pt))
  txt(215, 475, [1], size: 14pt)
  // v²/2g 尺寸
  draw.line(P(325, 465), P(325, 522), stroke: st(ink, 2.4pt),
    mark: (start: "triangle", end: "triangle", scale: 0.9, fill: ink))
  draw.line(P(315, 462), P(345, 462), stroke: st(ink, 2.0pt, dash: (3pt, 2pt)))
  draw.line(P(315, 522), P(345, 522), stroke: st(ink, 2.0pt, dash: (3pt, 2pt)))
  txt(368, 500, [$v^2 \/ 2 g$], size: 20pt)
  // HGL 绿虚线
  draw.line(P(10, 522), P(620, 522), stroke: st(green, 2.2pt, dash: (8pt, 5pt)))

  // ============ 右水槽（1.0 m） ============
  draw.line(P(625, 495), P(625, 625), stroke: st(ink, 2.6pt))
  draw.line(P(625, 625), P(868, 625), stroke: st(ink, 2.6pt))
  draw.line(P(865, 495), P(865, 625), stroke: st(ink, 2.6pt))
  draw.line(P(620, 522), P(868, 522), stroke: st(blue, 2.2pt))
  draw.line(P(620, 522), P(868, 522), stroke: st(green, 2.2pt, dash: (8pt, 5pt)))
  draw.line(P(620, 522), P(868, 522), stroke: st(red, 2.2pt, dash: (8pt, 4pt, 1.5pt, 4pt)))
  wtri(738, 512)
  txt(662, 505, [1.0m], size: 19pt)
  draw.circle(P(810, 552), radius: 15 * u, stroke: st(ink, 2.0pt))
  txt(810, 552, [2], size: 14pt)
  // EGL 红点划线（左槽段）
  draw.line(P(10, 462), P(620, 462), stroke: st(red, 2.2pt, dash: (8pt, 4pt, 1.5pt, 4pt)))

  // 图例
  txt(770, 392, [EGL], size: 22pt, fill: red)
  draw.line(P(695, 398), P(755, 398), stroke: st(red, 2.4pt, dash: (8pt, 4pt, 1.5pt, 4pt)))
  txt(732, 424, [HGL], size: 22pt, fill: green)
  draw.line(P(695, 420), P(725, 420), stroke: st(green, 2.4pt, dash: (8pt, 5pt)))
})
