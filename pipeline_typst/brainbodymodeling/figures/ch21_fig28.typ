// =============================================================
// 图 ch21_fig28 —— Linux 一阶细化模型与原始模型内存之比
// 原图：ch21_fig28.jpg（1063×879）
// 说明：数据点按原图逐点量取并手工列入；CeTZ 中以 px→cm 统一缩放。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, mblue, orange, green, dred, gridc, mb, mo, my, axes, dline, legend, mapf

#let W = 1063
#let H = 879
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(W / 2, 32, "内存占用缩放", size: 10.5pt, weight: "bold")
  txt(W / 2, 60, "一阶加密网格与原始网格对照（Linux）", size: 10.5pt, weight: "bold")
  let m = mapf(150,110,1025,785,(0,500),(0,3))
  axes(k, 150,110,1025,785,(0,500),(0,3), xticks: (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), yticks: (0, 0.5, 1, 1.5, 2, 2.5, 3), xlabel: "ka", ylabel: "内存比", label-size: 9pt, tick-size: 8pt, ylab-pad: 105)
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (1.48, 2, 1.9, 1.84, 1.81, 1.77, 1.76, 1.72, 1.65, 1.69, 1.63), col: mb, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((1.48, 2, 1.9, 1.84, 1.81, 1.77, 1.76, 1.72, 1.65, 1.69, 1.63).at(i)), 2.2, fill: mb) }
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (1.52, 2.08, 2.17, 2.12, 2.1, 2.06, 2, 1.99, 1.99, 1.91, 1.91), col: mo, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((1.52, 2.08, 2.17, 2.12, 2.1, 2.06, 2, 1.99, 1.99, 1.91, 1.91).at(i)), 2.2, fill: mo) }
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (1.59, 2.25, 2.3, 2.24, 2.18, 2.14, 2.07, 2.03, 1.96, 1.91, 1.91), col: my, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((1.59, 2.25, 2.3, 2.24, 2.18, 2.14, 2.07, 2.03, 1.96, 1.91, 1.91).at(i)), 2.2, fill: my) }
  rect(327,117,703,483, fill: white, stroke: none)
  let mi = mapf(330,120,700,480,(0,50),(0,3))
  axes(k, 330,120,700,480,(0,50),(0,3), xticks: (0,10,20,30,40,50), yticks: (0, 1, 2, 3), xlabel: "ka", ylabel: "内存比", tick-size: 7pt, label-size: 8pt, lw: 0.6pt, ylab-pad: 58, xlab-pad: 22)
  dline(k, mi, (0, 10, 20, 30, 40, 50), (0.9, 1.5, 1.48, 1.45, 1.42, 1.4), col: mb, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((0.9, 1.5, 1.48, 1.45, 1.42, 1.4).at(i)), 1.9, fill: mb) }
  dline(k, mi, (0, 10, 20, 30, 40, 50), (0.95, 1.55, 1.52, 1.48, 1.45, 1.43), col: mo, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((0.95, 1.55, 1.52, 1.48, 1.45, 1.43).at(i)), 1.9, fill: mo) }
  dline(k, mi, (0, 10, 20, 30, 40, 50), (0.65, 1.55, 1.52, 1.5, 1.48, 1.46), col: my, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((0.65, 1.55, 1.52, 1.5, 1.48, 1.46).at(i)), 1.9, fill: my) }
  rect(797, 134, 905, 206, fill: white, stroke: st(ink, 0.6pt))
  legend(k, 805, 150, (("精度 0", mb), ("精度 1", mo), ("精度 2", my)), size: 6.5pt, gap: 16)
})
