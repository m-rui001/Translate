// =====================================================================
// 图 13.23  ZGOUBI 输出：另一动量组下的 AUTOREF / MATRIX
// 原图：fig_13_23.png（1229×238 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1229, 238, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1229, 238, fill: white, stroke: none)
  mono(0, 2, (
    "  24 Keyword, label(s) :  AUTOREF",
    "Change of reference,  horizontal,   XC =  -10.92696167 cm ,  YC =    7.97509243 cm ,   A =    2.231348594 deg",
    "TRAJ 1 IEX,D,Y,T,Z,P,S,time :  1  0.8200     1.1102E-16    0.000       0.000       0.000       598.83",
    "  25 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   598.83344    cm  relative momentum :   0.820000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "       0.613414       1.194633E-07    0.00000       0.00000       0.00000       1.74520",
    "      -0.893233       -1.52425        0.00000       0.00000       0.00000      -0.423959",
    "      ...",
  ), size: 6.74pt, lh: 26.0)
})
