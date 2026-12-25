// =====================================================================
// 图 12.70  ZGOUBI 结果筛选命令：grep -n -c ' o 1 1.000000 0.000000 ' zgoubi.res
// 原图：fig_12_73.png（928×40 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(928, 40, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 928, 40, fill: white, stroke: none)
  mono(4, 7, ("grep -n -c '  o  1  1.000000       0.000000  '  zgoubi.res",), size: 8.58pt, lh: 24.0)
})
