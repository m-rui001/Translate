// =====================================================================
// 图 14.13  zgoubi.dat 输入：OBJET 段（单粒子初始条件）
// 原图：fig_14_13.png（536×280 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(536, 280, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 536, 280, fill: white, stroke: none)
  mono(0, 2, (
    "'OBJET'",
    "64.62444403717985",
    "1",
    "1   41   1   1   1   1",
    "0.  1.  0.  0.  0.  0.",
    "50.  0.  0.  0.  3.8685052339",
  ), size: 17pt, lh: 44)
})
