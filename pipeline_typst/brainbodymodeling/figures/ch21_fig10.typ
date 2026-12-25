// =============================================================
// 图 ch21_fig10 —— Windows 一阶细化模型与原始模型 FMM 时间之比
// 原图：ch21_fig10.jpg（1067×875）
// 说明：数据点按原图逐点量取并手工列入；CeTZ 中以 px→cm 统一缩放。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, mblue, orange, green, dred, gridc, mb, mo, my, axes, dline, legend, mapf

#let W = 1067
#let H = 875
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(W / 2, 32, "FMM 计算时间缩放", size: 10.5pt, weight: "bold")
  txt(W / 2, 60, "一阶加密网格与原始网格对照（Windows）", size: 10.5pt, weight: "bold")
  let m = mapf(150,110,1025,785,(0,500),(0,5))
  axes(k, 150,110,1025,785,(0,500),(0,5), xticks: (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), yticks: (0, 1, 2, 3, 4, 5), xlabel: "ka", ylabel: "FMM 时间比", label-size: 9pt, tick-size: 8pt, ylab-pad: 105)
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (3.08, 2.74, 2.59, 2.49, 2.37, 1.92, 1.8, 1.62, 1.48, 1.39, 1.32), col: mb, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((3.08, 2.74, 2.59, 2.49, 2.37, 1.92, 1.8, 1.62, 1.48, 1.39, 1.32).at(i)), 2.2, fill: mb) }
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (4.5, 4.29, 4, 3.55, 2.5, 2.2, 1.86, 1.71, 1.79, 1.48, 1.39), col: mo, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((4.5, 4.29, 4, 3.55, 2.5, 2.2, 1.86, 1.71, 1.79, 1.48, 1.39).at(i)), 2.2, fill: mo) }
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (4.27, 4, 3.64, 3.1, 2.66, 2.18, 2, 1.86, 1.62, 1.51, 1.4), col: my, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((4.27, 4, 3.64, 3.1, 2.66, 2.18, 2, 1.86, 1.62, 1.51, 1.4).at(i)), 2.2, fill: my) }
  rect(327,117,703,483, fill: white, stroke: none)
  let mi = mapf(330,120,700,480,(0,50),(0,4.8))
  axes(k, 330,120,700,480,(0,50),(0,4.8), xticks: (0,10,20,30,40,50), yticks: (0, 1.6, 3.2, 4.8), xlabel: "ka", ylabel: "FMM 时间比", tick-size: 7pt, label-size: 8pt, lw: 0.6pt, ylab-pad: 58, xlab-pad: 22)
  dline(k, mi, (0, 10, 20, 30, 40, 50), (2.85, 2.75, 2.71, 2.68, 2.66, 2.64), col: mb, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((2.85, 2.75, 2.71, 2.68, 2.66, 2.64).at(i)), 1.9, fill: mb) }
  dline(k, mi, (0, 10, 20, 30, 40, 50), (4.55, 4.4, 4.3, 4.2, 4.15, 4.1), col: mo, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((4.55, 4.4, 4.3, 4.2, 4.15, 4.1).at(i)), 1.9, fill: mo) }
  dline(k, mi, (0, 10, 20, 30, 40, 50), (4.15, 3.95, 3.78, 3.65, 3.55, 3.5), col: my, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((4.15, 3.95, 3.78, 3.65, 3.55, 3.5).at(i)), 1.9, fill: my) }
  rect(797, 134, 905, 206, fill: white, stroke: st(ink, 0.6pt))
  legend(k, 805, 150, (("精度 0", mb), ("精度 1", mo), ("精度 2", my)), size: 6.5pt, gap: 16)
})
