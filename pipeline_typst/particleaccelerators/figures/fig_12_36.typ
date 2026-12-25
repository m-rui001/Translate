// =====================================================================
// 图 12.37  二阶传输系数表（等宽数值输出）
// 原图：fig_12_36.png（1800×177 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1800, 177, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1800, 177, fill: white, stroke: none)
  mono(0, 6, (
    "1 16   1.15          1 26   6.27          1 36   0.00          1 46   0.00          1 56   0.00          1 66   0.00",
    "2 16   2.85          2 26   15.4          2 36   0.00          2 46   0.00          2 56   0.00          2 66   0.00",
    "3 16   0.00          3 26   0.00          3 36   1.02          3 46   5.89          3 56   0.00          3 66   0.00",
    "4 16   0.00          4 26   0.00          4 36   4.72          4 46   27.0          4 56   0.00          4 66   0.00",
  ), size: 8.6pt, lh: 40)
})
