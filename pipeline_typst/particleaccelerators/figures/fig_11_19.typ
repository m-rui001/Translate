// =====================================================================
// 图 11.19  TWISS 束流矩阵与周期色散（MKSA 单位）的 MAD-X 输出文本
// 原图：fig_11_19.png（818×179 px，等宽字体截图重排）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(818, 179, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 818, 179, fill: white, stroke: none)
  mono(0, 4, (
    "Beam matrix (beta/-alpha/-alpha/gamma) and periodic dispersion (MKSA units)",
  ), size: 6.7pt, lh: 16)
  mono(0, 26, (
    " 0.235199   -1.627054    0.000000    0.000000    0.000000   -0.001659",
    "-1.627054   15.507340    0.000000    0.000000    0.000000   -0.074719",
    " 0.000000    0.000000    0.233834    1.318588    0.000000    0.000000",
    " 0.000000    0.000000    1.318588   11.712066    0.000000    0.000000",
  ), size: 9.4pt, lh: 17)
  mono(100, 108, ("Betatron tunes (Q1 Q2 modes)",), size: 9.8pt, lh: 17)
  mono(62, 130, ("NU_Y =  0.35434753",), size: 9.4pt, lh: 17)
  mono(400, 130, ("NU_Z =  0.30712658",), size: 9.4pt, lh: 17)
})
