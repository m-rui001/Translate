// =====================================================================
// 图 13.20  ZGOUBI 输出：AUTOREF 与 MATRIX 关键字结果
// 原图：fig_13_20.png（1088×142 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1088, 142, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1088, 142, fill: white, stroke: none)
  mono(0, 2, (
    "  20 Keyword, label(s) :  AUTOREF",
    "Change of reference,  horizontal,   XC =   -3.63959164 cm ,   YC =   -1.99291260 cm ,    A =    0.000050933 deg",
    "TRAJ 1 IEX,D,Y,T,Z,P,S,time :  1  1.000     7.6575E-17    0.000       0.000       0.000       710.32",
    "   21 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   710.32118    cm  relative momentum :   1.00000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "      -0.403897       9.457240E-08    0.00000       0.00000       0.00000       3.02912",
    "      -1.72732        -2.48611        0.00000       0.00000       0.00000       1.529908E-03",
  ), size: 5.53pt, lh: 17.0)
})
