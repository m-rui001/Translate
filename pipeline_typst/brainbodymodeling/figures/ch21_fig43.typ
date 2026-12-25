// =============================================================
// 图 ch21_fig43 —— 时间比 N*(T1/TN) 与 log₂N 的关系（对数图）
// 原图：ch21_fig43.jpg（1054×879）
// 说明：数据点按原图逐点量取并手工列入；CeTZ 中以 px→cm 统一缩放。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, mblue, orange, green, dred, gridc, mb, mo, my, axes, dline, legend, mapf

#let W = 1054
#let H = 879
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(W / 2, 30, "时间比 N·(T₁/T_N) 随 log₂N 的变化", size: 11pt, weight: "bold")
  let m = mapf(145,95,1035,790,(0,6),(0.1,1))
  axes(k, 145,95,1035,790,(0,6),(0.1,1), xticks: (0,1,2,3,4,5,6), yticks: (0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1), xlabel: "log₂N", ylabel: "时间比 N·(T₁/T_N)", label-size: 9pt, tick-size: 8pt, ylab-pad: 105)
  dline(k, m, (0, 1, 2, 3, 4, 5, 6), (1, 0.58, 0.42, 0.3, 0.23, 0.21, 0.2), col: mb, t: 1.1pt)
  for i in range(7) { circle((m.x)((0, 1, 2, 3, 4, 5, 6).at(i)), (m.y)((1, 0.58, 0.42, 0.3, 0.23, 0.21, 0.2).at(i)), 2.8, fill: mb) }
  dline(k, m, (0, 1, 2, 3, 4, 5, 6), (1, 0.5, 0.34, 0.24, 0.2, 0.2, 0.21), col: mo, t: 1.1pt)
  for i in range(7) { circle((m.x)((0, 1, 2, 3, 4, 5, 6).at(i)), (m.y)((1, 0.5, 0.34, 0.24, 0.2, 0.2, 0.21).at(i)), 2.8, fill: mo) }
  dline(k, m, (0, 1, 2, 3, 4, 5, 6), (1, 0.65, 0.54, 0.5, 0.48, 0.46, 0.47), col: my, t: 1.1pt)
  for i in range(7) { circle((m.x)((0, 1, 2, 3, 4, 5, 6).at(i)), (m.y)((1, 0.65, 0.54, 0.5, 0.48, 0.46, 0.47).at(i)), 2.8, fill: my) }
  rect(770,110,995,235, fill: white, stroke: st(ink, 0.6pt))
  legend(k, 785, 135, (("Linux1", mb), ("Linux2", mo), ("Windows", my)), size: 7pt, gap: 26)
})
