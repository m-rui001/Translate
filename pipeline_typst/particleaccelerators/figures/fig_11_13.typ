// =====================================================================
// 图 11.14（原图截取的一行 Zgoubi 输出参数）
// 原图：fig_11_13.png（928×32 px）：首行坐标 0. 0. 与归一化 Twiss 参数
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(928, 32, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 928, 32, fill: white, stroke: none)
  mono(8, 6, ("0.    0.    1.00  1.00  1.00  1.00  1.00  1.    1.    1.    1.    1.00  1.00  1.00  1.00  1.00",), size: 9pt, lh: 14)
})
