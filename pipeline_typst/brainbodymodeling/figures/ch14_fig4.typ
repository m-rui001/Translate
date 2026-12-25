// =============================================================
// 图 ch14_fig4 —— 神经纤维 Rheobase 与 chronaxie 的强度-持续时间关系
// 原图：ch14_fig4.jpg（1065×460）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1065
#let H = 460
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let m = mapf(240, 28, 1165, 405, (0, 1.4), (0, 5.0))
  axes(k, 240, 28, 1165, 405, (0, 1.4), (0, 5.0), xticks: (0,0.2,0.4,0.6,0.8,1.0,1.2,1.4), yticks: (0,0.5,1,1.5,2,2.5,3,3.5,4,4.5,5), xlabel: "刺激持续时间 (ms)", ylabel: "刺激强度（× 基强度）", label-size: 14pt, tick-size: 12pt, ylab-pad: 80, xlab-pad: 48)
  let xs = (0.03,0.05,0.08,0.12,0.18,0.25,0.35,0.5,0.7,1.0,1.4)
  dline(k, m, xs, (4.8,3.3,2.2,1.65,1.32,1.16,1.07,1.0,0.96,0.94,0.93), col: rgb("#111111"), t: 1.8pt)
  dline(k, m, xs, (4.6,3.1,2.05,1.50,1.20,1.08,1.02,0.99,0.97,0.96,0.96), col: rgb("#777777"), t: 1.4pt, dash: "dashed")
  ln((240, (m.y)(1.0)), (1165, (m.y)(1.0)), stroke: st(rgb("#777777"), 0.8pt, dash: "dotted"))
  // 标注 rheobase 与 chronaxie
  ln((525, 225), (525, 405), stroke: st(rgb("#555555"), 0.8pt, dash: "dashed"))
  txt(525, 485, "时值", size: 14pt)
  arr((455, 145), (520, 112), scale: 0.8)
  txt(370, 130, "基强度", size: 14pt)
})
