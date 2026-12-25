// =====================================================================
// 图 weight_perturbation_quadratic_a —— 权重扰动下的二次代价曲线（近似）
// 原图：figures/weight_perturbation_quadratic_a.jpg（527×338）
// 一条开口向上的抛物线族与最小值/扰动标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 527
#let H = 338
#let k = kit(W, H, wcm: 10.0)
#let (P, circle, ln, arr, curve, txt) = (k.P, k.circle, k.ln, k.arr, k.curve, k.txt)

#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ln((50, 280), (500, 280), stroke: st(ink, 1.2pt))
  ln((270, 30), (270, 310), stroke: st(ink, 1.2pt))
  // 三条抛物线（不同权重扰动）
  curve(((80, 60), (170, 250), (250, 270), (270, 272), (300, 268), (390, 210), (470, 50)), stroke: st(rgb("#1f77b4"), 3pt))
  curve(((80, 40), (180, 265), (250, 310), (270, 315), (300, 305), (390, 235), (470, 70)), stroke: st(rgb("#ff7f0e"), 2.4pt))
  curve(((80, 85), (170, 235), (250, 252), (270, 255), (300, 250), (390, 190), (470, 35)), stroke: st(rgb("#2ca02c"), 2.4pt))
  txt(460, 310, [$theta$], size: 11pt)
  txt(60, 45, [代价], size: 10pt)
})
