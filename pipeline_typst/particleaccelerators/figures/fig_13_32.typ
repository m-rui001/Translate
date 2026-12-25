// =====================================================================
// 图 13.32  ZGOUBI 输出：优化前的传输矩阵
// 原图：fig_13_32.png（1045×338 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1045, 338, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1045, 338, fill: white, stroke: none)
  mono(0, 4, (
    "   20 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   502.01770    cm  relative momentum :   0.820000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "       0.143056       1.587350E-07    0.00000       0.00000       0.00000       3.06141",
    "      -5.95078        -1.13991        0.00000       0.00000       0.00000       1.590969E-01",
    "       0.00000       0.00000         1.00000       0.00000       0.00000       0.00000",
    "       0.00000       0.00000         0.00000       1.00000       0.00000       0.00000",
    "       0.00000       0.00000         0.00000       0.00000       1.00000       0.00000",
    "       0.00000       0.00000         0.00000       0.00000       0.00000       1.00000",
    "",
    "   21 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   502.01770    cm  relative momentum :   0.820000",
  ), size: 7.44pt, lh: 27.0)
})
