// =====================================================================
// 图 12.57  ZGOUBI 输出：参考粒子坐标变化与一阶传输矩阵 T
// 原图：fig_12_56.png（2168×480 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(2168, 480, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 2168, 480, fill: white, stroke: none)
  mono(0, 4, (
    "Refer. particle, before change of frame (start. of STRUC.)",
    "X = -1.000000E-04 CM   XP =  0.000000E+00 RAD   Y =  0.000000E+00 CM   YP =  0.000000E+00 RAD",
    "Z =  0.000000E+00 CM   DP/P =  0.000000E+00",
    "",
    "Refer. particle, at end of STRUC.",
    "X =  1.704643E-02 CM   XP =  2.335727E-03 RAD   Y =  1.000000E-04 CM   YP =  5.000000E-05 RAD",
    "Z =  0.000000E+00 CM   DP/P =  0.000000E+00",
    "",
    "TRANSFER MATRIX ORDRE 1",
    "",
    " 1 16   1.63380E+00   1 26  -1.66397E-02   1 36   0.00000E+00   1 46   0.00000E+00   1 56   0.00000E+00   1 66   0.00000E+00",
    " 2 16  -1.66397E-02   2 26   3.61000E-03   2 36   0.00000E+00   2 46   0.00000E+00   2 56   0.00000E+00   2 66   0.00000E+00",
    " 3 16   0.00000E+00   3 26   0.00000E+00   3 36   1.55094E+00   3 46  -1.66397E-02   3 56   0.00000E+00   3 66   0.00000E+00",
    " 4 16   0.00000E+00   4 26   0.00000E+00   4 36  -1.66397E-02   4 46   1.01400E-02   4 56   0.00000E+00   4 66   0.00000E+00",
  ), size: 5.72pt, lh: 33.0)
})
