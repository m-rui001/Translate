// =====================================================================
// 图 13.18  zgoubi.dat 输入：OBJET 段定义 670 MeV/c 质子与 61 组动量
// 原图：fig_13_18.png（1318×288 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1318, 288, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1318, 288, fill: white, stroke: none)
  mono(0, 2, (
    "'OBJET'",
    "2.23487943783 *1e3                                     ! 670 MeV/c for proton.",
    "1",
    "1  3    1   1    1   61     ! 61 groups of momenta, from 0 to +/-18% of 670MeV/c central momentum.",
    "0. 20.  .0  0.  0.  0.6E-2      ! Each group has 3 different take-off horizontal angles, 0 and",
    "0.  0.  0.  0.  1.          ! +/-20mrad so as to allow finding the focus region by IMAGES.",
  ), size: 7.50pt, lh: 40.0)
})
