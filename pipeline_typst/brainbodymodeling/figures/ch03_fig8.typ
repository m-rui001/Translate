// =============================================================
// 图 ch03_fig8 —— 未实施电流关断时 MST 的平均温度变化及最佳拟合
// 原图：ch03_fig8.jpg（685×365）
// 说明：示意图按原图像素量取，曲线/柱高按原图读数手工近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 685
#let H = 365
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(42, 18, 750, 622, (0, 350), (33, 43.5))
  axes(k, 42, 18, 750, 622, (0, 350), (33, 43.5), xticks: (0,50,100,150,200,250,300,350), yticks: (33,34,35,36,37,38,39,40,41,42,43), xlabel: "时间 (s)", ylabel: "MST 平均温度 (°C)", label-size: 9pt, tick-size: 8pt, ylab-pad: 58, xlab-pad: 30)
  ln((42, (m.y)(40.4)), (750, (m.y)(40.4)), stroke: st(ink, 1pt))
  let xs = (0,25,50,75,100,125,150,175,200,225,250,275,300,325,350)
  dline(k, m, xs, (33.4,35.7,37.3,38.5,39.4,40.05,40.65,41.05,41.45,41.75,42.05,42.35,42.65,42.95,43.25), col: rgb("#4daf4a"), t: 1.3pt)
  dline(k, m, xs, (33.3,35.1,36.1,36.9,37.6,38.0,38.35,38.65,38.95,39.15,39.4,39.55,39.7,39.85,40.0), col: rgb("#2f5fb3"), t: 1.3pt)
  dline(k, m, xs, (33.3,34.9,35.7,36.35,36.85,37.2,37.5,37.75,38.0,38.18,38.35,38.5,38.62,38.75,38.88), col: rgb("#d62728"), t: 1.3pt)
  rect(610, 500, 760, 610, fill: white, stroke: st(ink, 0.8pt))
  let leg = (("630 mA (0.70 I₀)", "rgbcol0"), ("675 mA (0.75 I₀)", "rgbcol1"), ("900 mA (1.00 I₀)", "rgbcol2"))
  ln((625, 525), (665, 525), stroke: st(rgb("#d62728"), 1.4pt)); txt(672, 525, "630 mA (0.70 I₀)", size: 9pt, anchor: "west")
  ln((625, 555), (665, 555), stroke: st(rgb("#2f5fb3"), 1.4pt)); txt(672, 555, "675 mA (0.75 I₀)", size: 9pt, anchor: "west")
  ln((625, 585), (665, 585), stroke: st(rgb("#4daf4a"), 1.4pt)); txt(672, 585, "900 mA (1.00 I₀)", size: 9pt, anchor: "west")
})
