// =====================================================================
// 图 13.30  ZGOUBI 输出：不同参考动量下的传输矩阵
// 原图：fig_13_30.png（1045×333 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1045, 333, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1045, 333, fill: white, stroke: none)
  mono(0, 4, (
    "   20 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   116.50000    cm  relative momentum :   0.218728",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "       0.613414       1.194633E-07    0.00000       0.00000       0.00000       1.74520",
    "      -0.893233       -1.52425        0.00000       0.00000       0.00000       0.843959",
    "       0.00000       0.00000         1.00000       0.00000       0.00000       0.00000",
    "       0.00000       0.00000         0.00000       1.00000       0.00000       0.00000",
    "       0.00000       0.00000         0.00000       0.00000       1.00000       0.00000",
    "       0.00000       0.00000         0.00000       0.00000       0.00000       1.00000",
  ), size: 7.44pt, lh: 25.0)
})
