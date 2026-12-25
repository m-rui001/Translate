// =====================================================================
// 图 12.69  ZGOUBI 命令行片段：'SPNPRT' PRINT MATRIX
// 原图：fig_12_72.png（392×32 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(392, 32, wcm: 10)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 392, 32, fill: white, stroke: none)
  mono(4, 5, ("'SPNPRT'  PRINT MATRIX",), size: 11.28pt, lh: 20.0)
})
