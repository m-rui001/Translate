// =====================================================================
// 图 14.15  ZGOUBI 输出：AUTOREF 改变参考粒子后的坐标
// 原图：fig_14_15.png（1294×90 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1294, 90, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1294, 90, fill: white, stroke: none)
  mono(60, 4, (
    " 6  Keyword, label(s) :  AUTOREF",
    "Change  of  reference,  horizontal, XC= -0.00011588 cm, YC = 49.999999 cm, A= -0. deg",
    "TRAJ 1 IEX,D,Y,T,Z,P,S,time :   1   3.869  -1.1786E-16  0. 0. 0.  225.56   9.44931E-02",
  ), size: 7.11pt, lh: 26.0)
})
