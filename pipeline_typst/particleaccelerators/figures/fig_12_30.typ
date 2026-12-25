// =====================================================================
// 图 12.31  MAD-X/BETA 输出：MARKER Target 处的 4×4 束流矩阵
// 原图：fig_12_30.png（1552×432 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1552, 432, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1552, 432, fill: white, stroke: none)
  mono(60, 6, ("37  Keyword, label(s) :    MARKER       Target",), size: 7.5pt, lh: 30)
  mono(4, 76, ("Reference particle (#       1), path length :    1589.1000 cm    relative momentum : 1.000000",), size: 11.5pt, lh: 28)
  mono(96, 140, ("BEAM  MATRIX (beta/alpha/alpha/gamma),",), size: 11.5pt, lh: 28)
  mono(1010, 140, ("FINAL",), size: 11.5pt, lh: 28)
  mono(180, 168, ("3.00026          -2.153829E-05       0.00000          0.00000",), size: 11.5pt, lh: 34)
  mono(180, 202, ("-2.153829E-05        0.333284          0.00000          0.00000",), size: 11.5pt, lh: 34)
  mono(180, 236, ("0.00000              0.00000          9.99788       9.805930E-05",), size: 11.5pt, lh: 34)
  mono(180, 270, ("0.00000              0.00000       9.805930E-05       0.100014",), size: 11.5pt, lh: 34)
})
