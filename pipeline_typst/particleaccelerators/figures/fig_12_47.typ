// =====================================================================
// 图 12.48  ZGOUBI OBJET/PARTICUL/DRIFT 输入数据文件（等宽文本）
// 原图：fig_12_47.png（1888×728 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1888, 728, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1888, 728, fill: white, stroke: none)
  mono(20, 6, (
    "'OBJET'",
    "   .50000E+00   .50000E+00   .10000E+01   .10000E+01   .10000E+00   .10000E+00",
    "   .10000E+01   .00000E+00   .00000E+00   .00000E+00   .00000E+00   .10000E+01",
    "   .10000E+01   .10000E+00   .00000E+00   .00000E+00   .00000E+00   .00000E+00",
    "   .10000E+01   .00000E+00   .00000E+00   .00000E+00   .00000E+00   .00000E+00",
    "   .10000E+01",
    "'PARTICUL'    PROTON",
    "",
    "'DRIFT'   559.0   20",
    "",
    "'MULTIPOL'  QF     QUADRUPOLE",
    "     .20000E+00  .00000E+00  .00000E+00   .00000E+00   .00000E+00",
    "     .10000E+01  .00000E+00   .00000E+00",
  ), size: 9.0pt, lh: 44)
})
