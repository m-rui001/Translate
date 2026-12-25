// =====================================================================
// 图 13.35  ZGOUBI 输出：四极透镜强度与聚焦参数拟合结果
// 原图：fig_13_35.png（1088×214 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1088, 214, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1088, 214, fill: white, stroke: none)
  mono(0, 2, (
    "************************************************************************************",
    "  STATUS OF VARIABLES  (Iteration #   400 /    400 max.)",
    "LMNT VAR PARAM   MINIMUM       INITIAL      FINAL        MAXIMUM    STEP      NAME     LBL1",
    "   11   1    1  -2.000E+00    0.000E+00    4.625E-01    2.000E+00   1.000E-04    MQ1        -",
    "   11   2    1  -2.000E+00    0.000E+00    3.625E-01    2.000E+00   1.000E-04    MQ2        -",
    "   11   3    1  -2.000E+00    0.000E+00   -1.250E-01    2.000E+00   1.000E-04    MQ3        -",
    "   11   4    1  -2.000E+00    0.000E+00    2.500E-01    2.000E+00   1.000E-04    FQ         -",
    "  STATUS OF CONSTRAINTS (Target penalty = 1.0000E-15)",
    " Fit reached penalty value  1.2377E-18",
  ), size: 7.90pt, lh: 23.0)
})
