// =====================================================================
// 图 1.21 —— 边界条件标注 $T_infinity = 20 °"C"$
// 原图：figures/fig01-21.png（286×145 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 7
#let Hpx = 145
#let u = W / 286
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(286, 145), fill: white, stroke: none)
  draw.content(P(143, 72), text(size: fs(36))[$T_infinity = 20 °"C"$], anchor: "center")
})
