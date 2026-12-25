// =====================================================================
// 图 14.16  gnuplot 命令：读取 zgoubi.fai 绘制相空间散点
// 原图：fig_14_16.png（1293×71 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1293, 71, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1293, 71, fill: white, stroke: none)
  mono(0, 8, (
    "cm2m = 1e-2; mrd2rd = 1e-3",
    "plot './zgoubi.fai' u ($10 *cm2m):($11 *mrd2rd) w p ps .9 pt ; pause 2",
  ), size: 7.66pt, lh: 28.0)
})
