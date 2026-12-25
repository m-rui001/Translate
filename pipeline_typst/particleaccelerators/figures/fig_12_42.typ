// =====================================================================
// 图 12.43  二阶传输系数表（等宽数值输出，科学计数法）
// 原图：fig_12_42.png（1984×184 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1984, 184, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1984, 184, fill: white, stroke: none)
  mono(0, 6, (
    "1 16   1.678E-07      1 26   7.882E-07      1 36   1.517E-14      1 46  -1.116E-12      1 56   0.00           1 66   0.00",
    "2 16   2.293E-07      2 26   7.515E-07      2 36   3.840E-14      2 46  -3.400E-12      2 56   0.00           2 66   0.00",
    "3 16   1.631E-13      3 26  -1.349E-13      3 36   1.079E-06      3 46   6.189E-06      3 56   0.00           3 66   0.00",
    "4 16   4.462E-13      4 26  -8.443E-13      4 36   4.015E-06      4 46   2.299E-05      4 56   0.00           4 66   0.00",
  ), size: 8.2pt, lh: 42)
})
