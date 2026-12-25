// =====================================================================
//  图 ch12_fig14 —— 振荡幅值（x_max − x_min）随反馈增益 a 的分岔曲线
//  a < 0.8 时振幅为 0；a > 0.8 起振幅快速增大并趋于饱和（a=1.1 时约 1050 nm）
//  原图：figures/ch12_fig14.png（685×338）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 338, wcm: 13.0)
#let (P, circle, ln, txt, u) = (kit.P, kit.circle, kit.ln, kit.txt, kit.u)
#set page(width: 13.0cm, height: 338 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let bluec = rgb("#1f6fb5")

#context canvas({
  draw.rect(P(0, 0), P(685, 338), fill: white, stroke: none)

  let x0 = 84
  let x1 = 668
  let y0 = 16
  let y1 = 298
  let X(a) = x0 + (a - 0.6) / 0.5 * (x1 - x0)
  let Y(v) = y1 - v / 1100 * (y1 - y0)

  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.8pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.8pt))
  for (i, a) in ((0, 0.6), (1, 0.7), (2, 0.8), (3, 0.9), (4, 1.0), (5, 1.1)) {
    let x = X(a)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: st(ink, 0.7pt))
    txt(x, y1 + 18, [#a], size: 10pt)
  }
  for v in (0, 200, 400, 600, 800, 1000) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 - 5, y), stroke: st(ink, 0.7pt))
    txt(x0 - 8, y, [#v], size: 10pt, anchor: "east")
    draw.line(P(x0, y), P(x1, y), stroke: st(rgb("#e8e8e8"), 0.4pt))
  }
  txt(x0 - 32, 160, [x], size: 12pt, style: "italic", angle: 90deg)
  txt(45, 200, [最大], size: 9pt, style: "italic", angle: 90deg)
  txt(58, 180, [−], size: 13pt, angle: 90deg)
  txt(58, 230, [x], size: 12pt, style: "italic", angle: 90deg)
  txt(43, 250, [最小], size: 9pt, style: "italic", angle: 90deg)
  txt(380, 334, [a], size: 12pt, style: "italic")

  let data = ((0.6, 0), (0.63, 0), (0.66, 0), (0.69, 0), (0.72, 0), (0.75, 0), (0.78, 0), (0.80, 0),
    (0.825, 250), (0.85, 505), (0.875, 655), (0.90, 755), (0.925, 830), (0.95, 890), (0.975, 935),
    (1.00, 975), (1.025, 1010), (1.05, 1040), (1.075, 1055), (1.10, 1065))
  for (a, v) in data {
    circle(X(a), Y(v), 3.0, fill: bluec, stroke: none)
  }
})