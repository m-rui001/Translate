// =============================================================
// 图 ch18_fig10 —— 达到 d 处最大 SAR 所需电流 I(d)
// 原图：ch18_fig10.jpg（1075×892）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1075
#let H = 892
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(100, 30, 1170, 800, (0, 0.1), (0, 3.5))
  axes(k, 100, 30, 1170, 800, (0, 0.1), (0, 3.5), xticks: (0,0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09,0.1), yticks: (0,0.5,1,1.5,2,2.5,3,3.5), xlabel: "d (m)", ylabel: "电流 (A)", label-size: 18pt, tick-size: 16pt, ylab-pad: 85, xlab-pad: 55, title: "达到最大 SAR 所需电流随 d 的变化", title-size: 18pt)
  let xs = (0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09,0.1)
  dline(k, m, xs, (0.47,0.65,0.84,1.08,1.33,1.61,1.97,2.32,2.76,3.18), col: rgb("#d62728"), t: 2.0pt)
  // 网格
  for xx in (0.01,0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09) { ln(((m.x)(xx), 30), ((m.x)(xx), 800), stroke: st(rgb("#dddddd"), 0.5pt)) }
  for yy in (0.5,1,1.5,2,2.5,3) { ln((100, (m.y)(yy)), (1170, (m.y)(yy)), stroke: st(rgb("#dddddd"), 0.5pt)) }
})
