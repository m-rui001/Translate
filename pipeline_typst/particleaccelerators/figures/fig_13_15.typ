// =====================================================================
// 图 13.15  ZGOUBI 输出：焦点搜索中的最小/最大间距
// 原图：fig_13_15.png（1080×80 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1080, 80, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1080, 80, fill: white, stroke: none)
  mono(80, 4, (
    "ECART MINIMUM (DC) =  1.000000E+00 CM",
    "ECART MAXIMUM (DC) =  1.000000E+00 CM",
  ), size: 10.44pt, lh: 34.0)
})
