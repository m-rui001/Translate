// =====================================================================
// 图 13.38  ZGOUBI 输出：约束状态与拟合惩罚值
// 原图：fig_13_38.png（1095×316 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1095, 316, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1095, 316, fill: white, stroke: none)
  mono(0, 2, (
    "  STATUS OF CONSTRAINTS (Target penalty = 1.0000E-15)",
    "TYPE I J LMNT#      DESIRED          WEIGHT        REACHED       KI2     NAME       LBL1",
    "  1  1 1   13    0.000000E+00    1.000E+00    -3.385E-08    1.15E-15  IMAGE      -",
    "  1  1 2   13    0.000000E+00    1.000E+00     2.461E-08    6.06E-16  IMAGE      -",
    "  1  1 3   13    0.000000E+00    1.000E+00    -1.507E-08    2.27E-16  IMAGE      -",
    "  2  1 1   13    0.000000E+00    1.000E+00     1.016E-09    1.03E-18  IMAGE      -",
    "  2  2 1   13    0.000000E+00    1.000E+00    -1.016E-09    1.03E-18  IMAGE      -",
    "  3  1 1   13    0.000000E+00    1.000E+00     4.831E-09    2.33E-17  IMAGE      -",
    "  3  1 2   13    0.000000E+00    1.000E+00    -4.831E-09    2.33E-17  IMAGE      -",
    "  3  1 3   13    0.000000E+00    1.000E+00    -1.072E-09    1.15E-18  IMAGE      -",
    " Fit reached penalty value  1.3277E-17",
  ), size: 7.90pt, lh: 23.0)
})
