// =====================================================================
// 图 13.22  ZGOUBI 输出：AUTOREF 与 MATRIX（焦点处参考轨道）
// 原图：fig_13_22.png（1229×164 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1229, 164, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1229, 164, fill: white, stroke: none)
  mono(0, 2, (
    "  19 Keyword, label(s) :  AUTOREF",
    "Change of reference,  horizontal,   XC =  -110.69095638 cm ,  YC =    -55.49409770 cm ,   A =    1.590332936 deg",
    "TRAJ 1 IEX,D,Y,T,Z,P,S,time :  1  0.8200     2.2204E-15    0.000       0.000       0.000       567.99",
    "   20 Keyword, label(s) :  MATRIX",
    "Reference particle (#     1), path length :   567.99147    cm  relative momentum :   0.820000",
    "                TRANSFER MATRIX  ORDRE  1  (MKSA units)",
    "      -0.334343       1.246995E-07    0.00000       0.00000       0.00000       2.20578",
    "      -2.27095        -3.06684        0.00000       0.00000       0.00000      -0.442606",
  ), size: 6.12pt, lh: 20.0)
})
