// =============================================================
// 图 ch21_fig42 —— 总运行时间与集合数量 N 的关系（Windows/Linux 对比）
// 原图：ch21_fig42.jpg（1054×879）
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
  txt(W / 2, 30, "总运行时间随批次数 N 的变化", size: 11pt, weight: "bold")
  let m = mapf(145,95,1035,790,(0,70),(0,100))
  axes(k, 145,95,1035,790,(0,70),(0,100), xticks: (0,10,20,30,40,50,60,70), yticks: (0,10,20,30,40,50,60,70,80,90,100), xlabel: "批次数 N", ylabel: "总运行时间（秒）", label-size: 9pt, tick-size: 8pt, ylab-pad: 105)
  dline(k, m, (1, 2, 3, 4, 5, 8, 16, 32, 64), (5.5, 6.5, 7.5, 8.4, 9.2, 12.2, 19.2, 35.5, 67.3), col: mb, t: 1.1pt)
  for i in range(9) { circle((m.x)((1, 2, 3, 4, 5, 8, 16, 32, 64).at(i)), (m.y)((5.5, 6.5, 7.5, 8.4, 9.2, 12.2, 19.2, 35.5, 67.3).at(i)), 2.8, fill: mb) }
  dline(k, m, (1, 2, 3, 4, 5, 8, 16, 32, 64), (4.8, 5.8, 6.8, 7.8, 8.8, 11, 18, 35.5, 76), col: mo, t: 1.1pt)
  for i in range(9) { circle((m.x)((1, 2, 3, 4, 5, 8, 16, 32, 64).at(i)), (m.y)((4.8, 5.8, 6.8, 7.8, 8.8, 11, 18, 35.5, 76).at(i)), 2.8, fill: mo) }
  dline(k, m, (1, 2, 3, 4, 5, 8, 16, 32, 64), (4.5, 5.5, 6.5, 7.8, 9, 12.5, 23, 44, 90.5), col: my, t: 1.1pt)
  for i in range(9) { circle((m.x)((1, 2, 3, 4, 5, 8, 16, 32, 64).at(i)), (m.y)((4.5, 5.5, 6.5, 7.8, 9, 12.5, 23, 44, 90.5).at(i)), 2.8, fill: my) }
  rect(780,635,995,760, fill: white, stroke: st(ink, 0.6pt))
  legend(k, 795, 660, (("Linux1", mb), ("Linux2", mo), ("Windows", my)), size: 7pt, gap: 26)
})
