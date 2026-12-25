// =====================================================================
// 图 11.25  Zgoubi 输出：Concentration ellipses（各相空间浓度椭圆参数）
// 原图：fig_11_27.png（1108×133 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1108, 133, wcm: 16.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 7pt, lang: "en")

#context canvas({
  rect(0, 0, 1108, 133, fill: white, stroke: none)
  mono(0, 2, (
    "----------------- Concentration ellipses :",
    "surface/pi              alpha         beta        <X>         <XP>      numb. of prtcls ratio   space pass#",
    "                                                                        n ellips, out",
    "2.8901E-11 [m.rad]     1.6524E+00   7.4334E+00  9.285078E-03 -2.419357E-03 5000  3993 0.7986   (Y,T)  13",
    "0.0000E+00 [m.rad]     0.0000E+00   1.0000E+00  0.000000E+00  0.000000E+00 5000  5000 1.000    (Z,P)  13",
    "3.3939E-07 [mu_s.MeV] -1.7004E+00   7.4845E-08  8.075575E+00  2.104242E+04 5000  3942 0.7884   (t,K)  13",
  ), size: 5.7pt, lh: 17)
})
