// =====================================================================
// 图 13.24  ZGOUBI 输出：AUTOREF / MATRIX 结果（第三个动量组）
// 原图：fig_13_24.png（1229×238 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1229, 238, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1229, 238, fill: white, stroke: none)
  mono(0, 2, (
    "  16 Keyword, label(s) :  AUTOREF",
    "Change of reference,  horizontal,   XC =  -24.68432097 cm ,  YC =   -8.24392387 cm ,   A =   -1.227014090 deg",
    "TRAJ 1 IEX,D,Y,T,Z,P,S,time :  1  0.8200     7.7876E-17    0.000       0.000       0.000       595.70",
    "  17 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   595.69590    cm  relative momentum :   0.820000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "       0.589235       1.743536E-07    0.00000       0.00000       0.00000       1.92613",
    "      -1.01723        -1.53396        0.00000       0.00000       0.00000      -0.492262",
    "      ...",
  ), size: 6.74pt, lh: 26.0)
})
