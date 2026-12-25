// =====================================================================
// 图 12.68  SPNPRT MATRIX 输出：自旋矢量、自旋传输矩阵与进动角
// 原图：fig_12_67.png（2128×1320 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(2128, 1320, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 2128, 1320, fill: white, stroke: none)
  mono(0, 4, (
    "*********************************************************************************",
    "  10  Keyword, label(s) :   SPNPRT      MATRIX",
    "",
    "                        -- 1  GROUPS  OF  MOMENTA  FOLLOW  --",
    "             ------------------------------------------------------------------",
    "             Momentum group #1 (D=   1.000000E+00;  particles  1  to 3 ;",
    "",
    "     Spin components of the    3 particles, spin angles :",
    "      INITIAL                                FINAL",
    "  SX     SY     SZ    |S|      SX      SY      SZ  |S|      GAMMA  |Si,Sf|  (Z,Sf_yz) (Z,Sf)",
    "                                                               (deg.)   (deg.)   (deg.)",
    "                                                       (Sf_yz : projection of Sf on YZ plane)",
    "o 1 1.000 0.000 0.000 1.000  0.866025 -0.500000 -0.000000 1.000000 1.6849 30.000 90.000 90.000",
    "o 1 0.000 1.000 0.000 1.000  0.500000  0.866025  0.000000 1.000000 1.6849 30.000 90.000 90.000",
    "o 1 0.000 0.000 1.000 1.000  0.000000 -0.000000  1.000000 1.000000 1.6849  0.000 00.000  0.000",
    "",
    "           Spin transfer matrix, momentum group # 1 :",
    "        0.866025        0.500000        1.933926E-17",
    "       -0.500000        0.866025       -1.508203E-17",
    "       -2.429799E-17    3.436238E-18    1.00000",
    "",
    "Determinant =       1.0000000000",
    "Trace =     2.7320507888;  spin precession acos((trace-1)/2) =   30.0000010762 deg",
    "Precession axis : ( 0.00, 0.00,-1.00) ->  angle to (X,Y) plane, X axis, Z axis :  -90.00, 90.00, 180.00 deg",
    "Spin precession/2pi (or Qs, fractional) :    8.3333E-02",
    "*********************************************************************************",
  ), size: 6.87pt, lh: 52.0)
})
