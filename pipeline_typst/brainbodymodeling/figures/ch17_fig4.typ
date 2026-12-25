// =============================================================
// 图 ch17_fig4 —— 不同神经纤维的强度-持续时间曲线
// 原图：ch17_fig4.jpg（916×599）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 916
#let H = 599
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(100, 20, 880, 560, (0, 1.0), (0, 5.0))
  axes(k, 100, 20, 880, 560, (0, 1.0), (0, 5.0), xticks: (0,0.2,0.4,0.6,0.8,1.0), yticks: (0,0.5,1.0,1.5,2.0,2.5,3.0,3.5,4.0,4.5,5.0), xlabel: "持续时间 (ms)", ylabel: "刺激强度 (V/m)", label-size: 11pt, tick-size: 10pt, ylab-pad: 55, xlab-pad: 35)
  let xs = (0.02,0.04,0.06,0.1,0.15,0.22,0.32,0.45,0.65,1.0)
  dline(k, m, xs, (4.6,3.0,2.15,1.35,1.02,0.84,0.74,0.68,0.65,0.63), col: rgb("#222222"), t: 1.6pt)
  dline(k, m, xs, (4.9,3.4,2.55,1.68,1.30,1.12,1.04,1.0,0.98,0.97), col: rgb("#666666"), t: 1.3pt, dash: "dashed")
  dline(k, m, xs, (3.9,2.5,1.85,1.25,1.02,0.90,0.83,0.80,0.78,0.77), col: rgb("#888888"), t: 1.3pt, dash: "dotted")
})
