// =====================================================================
// 图 12.66  ZGOUBI 拟合输出：变量状态与约束（WIENFILT / #E_WFSegment）
// 原图：fig_12_65.png（1816×720 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1816, 720, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1816, 720, fill: white, stroke: none)
  mono(0, 4, (
    "************************************************************************************",
    "  STATUS OF VARIABLES   (Iteration #     0 /    999 max.)",
    "LMNT VAR PARAM   MINIMUM       INITIAL      FINAL        MAXIMUM    STEP      NAME     LBL1",
    "   6   1   11   -3.420E+06   -1.900E+06  -982938.94    -3.800E+05   0.163    WIENFILT   -",
    "   6   2   12    1.600E-03    8.000E-03   4.07378127E-03 1.440E-02 6.744E-10 WIENFILT   -",
    "  STATUS OF CONSTRAINTS (Target penalty = 1.0000E-15)",
    "TYPE I J LMNT#      DESIRED          WEIGHT        REACHED       KI2     NAME       LBL1",
    "  3  1 2    7    0.000000E+00    1.000E+00    2.891169E-10  Infinity MARKER  #E_WFSegment",
    "  3  1 3    7    0.000000E+00    1.000E+00    1.129879E-08  Infinity MARKER  #E_WFSegment",
    " 10  1 1    7    5.235988E-01    1.000E+00    5.235988E-01  Infinity MARKER  #E_WFSegment",
    " 10  1 4    7    1.000000E+00    1.000E+00    1.000000E+00       NaN MARKER  #E_WFSegment",
    " 10  2 4    7    1.000000E+00    1.000E+00    1.000000E+00       NaN MARKER  #E_WFSegment",
    " 10  3 4    7    1.000000E+00    1.000E+00    1.000000E+00       NaN MARKER  #E_WFSegment",
    " Fit reached penalty value  4.8086E-16",
    "************************************************************************************",
  ), size: 8.07pt, lh: 46.0)
})
