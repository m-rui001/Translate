// =====================================================================
// 图 13.19  ZGOUBI 输出：AUTOREF 参考轨道变换与一阶传输矩阵
// 原图：fig_13_19.png（1318×313 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1318, 313, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1318, 313, fill: white, stroke: none)
  mono(0, 2, (
    "  19 Keyword, label(s) :  AUTOREF",
    "Change of reference,  horizontal,   XC =    62.82642826 cm ,  YC =    50.90018683 cm ,   A =    -0.144265986 deg",
    "TRAJ 1 IEX,D,Y,T,Z,P,S,time :  1  1.180      1.0270E-15    0.000       0.000       0.000        814.30",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "      -0.355969       -1.573645E-06    0.00000       0.00000       0.00000       3.26950",
    "      -1.68097        -2.62716        0.00000       0.00000       0.00000      -8.186927E-02",
  ), size: 6.56pt, lh: 36.0)
})
