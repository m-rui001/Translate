// =============================================================
// 图 ch17_fig3 —— 计算得到的意外刺激概率随刺激强度变化
// 原图：ch17_fig3.jpg（915×601）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 915
#let H = 601
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(80, 20, 870, 560, (20, 100), (0, 1.0))
  axes(k, 80, 20, 870, 560, (20, 100), (0, 1.0), xticks: (20,30,40,50,60,70,80,90,100), yticks: (0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1.0), xlabel: "刺激幅度 (V/m)", ylabel: "意外刺激概率", label-size: 11pt, tick-size: 10pt, ylab-pad: 58, xlab-pad: 35)
  // 两条肩部上升曲线
  let xs = (20,30,40,50,60,70,80,90,100)
  dline(k, m, xs, (0.0,0.02,0.08,0.22,0.42,0.62,0.80,0.92,0.98), col: rgb("#2f5fb3"), t: 1.4pt)
  dline(k, m, xs, (0.0,0.005,0.02,0.07,0.16,0.30,0.48,0.65,0.80), col: rgb("#999999"), t: 1.4pt, dash: "dashed")
})
