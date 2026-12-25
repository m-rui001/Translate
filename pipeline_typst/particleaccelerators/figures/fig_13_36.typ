// =====================================================================
// 图 13.36  ZGOUBI 输出：优化后的传输矩阵
// 原图：fig_13_36.png（1000×291 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1000, 291, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1000, 291, fill: white, stroke: none)
  mono(0, 4, (
    "   20 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   502.01770    cm  relative momentum :   0.820000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "       2.96660       2.188315E-07    0.00000       0.00000       0.00000       3.06141",
    "      -35.3729        -2.77011        0.00000       0.00000       0.00000       1.432525E-01",
    "",
    "   21 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   502.01770    cm  relative momentum :   0.820000",
  ), size: 7.44pt, lh: 30.0)
})
