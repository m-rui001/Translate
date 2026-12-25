// =====================================================================
// 图 12.46  二阶传输系数表（等宽数值输出）
// 原图：fig_12_45.png（1984×184 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1984, 184, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1984, 184, fill: white, stroke: none)
  mono(0, 6, (
    "1 16   4.076E-07      1 26  -7.286E-07      1 36  -4.989E-10      1 46  -1.960E-09      1 56   0.00           1 66   0.00",
    "2 16   1.408E-06      2 26  -3.008E-07      2 36  -1.796E-09      2 46  -6.978E-09      2 56   0.00           2 66   0.00",
    "3 16   4.352E-14      3 26   9.639E-13      3 36   4.999E-07      3 46  -3.647E-07      3 56   0.00           3 66   0.00",
    "4 16   1.149E-13      4 26   2.278E-12      4 36   4.268E-07      4 46  -7.152E-06      4 56   0.00           4 66   0.00",
  ), size: 8.2pt, lh: 42)
})
