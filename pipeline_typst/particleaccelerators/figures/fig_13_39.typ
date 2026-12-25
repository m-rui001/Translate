// =====================================================================
// 图 13.39  ZGOUBI 输出：拟合约束条件表与目标惩罚值
// 原图：fig_13_39.png（1000×441 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1000, 441, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1000, 441, fill: white, stroke: none)
  mono(0, 4, (
    "  STATUS OF CONSTRAINTS (Target penalty = 1.0000E-15)",
    "TYPE I J LMNT#      DESIRED          WEIGHT        REACHED       KI2     NAME       LBL1",
    "  5  1 1   12    0.000000E+00    1.000E+00     1.391E-09    1.93E-18  IMAGE      -",
    "  5  1 2   12    0.000000E+00    1.000E+00    -4.938E-09    2.44E-17  IMAGE      -",
    "  5  1 3   12    0.000000E+00    1.000E+00    -2.862E-10    8.19E-20  IMAGE      -",
    "  6  1 1   12    0.000000E+00    1.000E+00     2.188E-09    4.79E-18  IMAGE      -",
    "  6  2 1   12    0.000000E+00    1.000E+00    -2.188E-09    4.79E-18  IMAGE      -",
    "  7  1 1   12    0.000000E+00    1.000E+00     8.659E-10    7.50E-19  IMAGE      -",
    "  7  1 2   12    0.000000E+00    1.000E+00    -8.659E-10    7.50E-19  IMAGE      -",
    "  8  1 1   12    0.000000E+00    1.000E+00     1.267E-10    1.61E-20  IMAGE      -",
    "  8  2 1   12    0.000000E+00    1.000E+00    -1.267E-10    1.61E-20  IMAGE      -",
    "  9  1 1   12    0.000000E+00    1.000E+00     2.798E-11    7.83E-22  IMAGE      -",
    "  9  1 2   12    0.000000E+00    1.000E+00    -2.798E-11    7.83E-22  IMAGE      -",
    " 10  1 1   12    0.000000E+00    1.000E+00     1.859E-10    3.46E-20  IMAGE      -",
    " 10  1 2   12    0.000000E+00    1.000E+00    -1.859E-10    3.46E-20  IMAGE      -",
    " 11  1 1   12    0.000000E+00    1.000E+00     3.638E-11    1.32E-21  IMAGE      -",
    " 11  1 2   12    0.000000E+00    1.000E+00    -3.638E-11    1.32E-21  IMAGE      -",
    " Fit reached penalty value  1.5246E-17",
  ), size: 7.86pt, lh: 25.0)
})
