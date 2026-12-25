// =====================================================================
// 图 13.29  ZGOUBI 输出：焦面处参考粒子传输矩阵（初始状态）
// 原图：fig_13_29.png（1045×338 px，等宽文本）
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
    "Reference particle (#     1), path length :   133.51769    cm  relative momentum :   0.820000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "       0.727646       1.407817E-07    0.00000       0.00000       0.00000       3.21768",
    "      -1.11126        -0.847072       0.00000       0.00000       0.00000       1.556322E-01",
    "       0.00000       0.00000         1.00000       0.00000       0.00000       0.00000",
    "       0.00000       0.00000         0.00000       1.00000       0.00000       0.00000",
    "       0.00000       0.00000         0.00000       0.00000       1.00000       0.00000",
    "       0.00000       0.00000         0.00000       0.00000       0.00000       1.00000",
    "",
    "   21 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   133.51769    cm  relative momentum :   0.820000",
  ), size: 7.44pt, lh: 27.0)
})
