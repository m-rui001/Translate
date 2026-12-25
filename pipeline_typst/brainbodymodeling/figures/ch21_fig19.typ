// =============================================================
// 图 ch21_fig19 —— Linux 一阶细化模型与原始模型 FMM 时间之比
// 原图：ch21_fig19.jpg（1067×892）
// 说明：数据点按原图逐点量取并手工列入；CeTZ 中以 px→cm 统一缩放。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, mblue, orange, green, dred, gridc, mb, mo, my, axes, dline, legend, mapf

#let W = 1067
#let H = 892
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(W / 2, 32, "FMM 计算时间缩放", size: 10.5pt, weight: "bold")
  txt(W / 2, 60, "一阶加密网格与原始网格对照（Linux）", size: 10.5pt, weight: "bold")
  let m = mapf(150,110,1025,785,(0,500),(0,5))
  axes(k, 150,110,1025,785,(0,500),(0,5), xticks: (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), yticks: (0, 1, 2, 3, 4, 5), xlabel: "ka", ylabel: "FMM 时间比", label-size: 9pt, tick-size: 8pt, ylab-pad: 105)
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (3.35, 2.68, 2.07, 1.8, 1.58, 1.46, 1.38, 1.34, 1.29, 1.26, 1.24), col: mb, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((3.35, 2.68, 2.07, 1.8, 1.58, 1.46, 1.38, 1.34, 1.29, 1.26, 1.24).at(i)), 2.2, fill: mb) }
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (3.3, 2.94, 2.56, 2.22, 1.9, 1.71, 1.58, 1.49, 1.33, 1.31, 1.29), col: mo, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((3.3, 2.94, 2.56, 2.22, 1.9, 1.71, 1.58, 1.49, 1.33, 1.31, 1.29).at(i)), 2.2, fill: mo) }
  dline(k, m, (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (4.79, 3.16, 2.77, 2.48, 2.24, 1.98, 1.84, 1.71, 1.62, 1.57, 1.51), col: my, t: 1.1pt)
  for i in range(11) { circle((m.x)((0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((4.79, 3.16, 2.77, 2.48, 2.24, 1.98, 1.84, 1.71, 1.62, 1.57, 1.51).at(i)), 2.2, fill: my) }
  rect(327,117,703,483, fill: white, stroke: none)
  let mi = mapf(330,120,700,480,(0,50),(0,5))
  axes(k, 330,120,700,480,(0,50),(0,5), xticks: (0,10,20,30,40,50), yticks: (0, 1.7, 3.3, 5), xlabel: "ka", ylabel: "FMM 时间比", tick-size: 7pt, label-size: 8pt, lw: 0.6pt, ylab-pad: 58, xlab-pad: 22)
  dline(k, mi, (0, 10, 20, 30, 40, 50), (3.35, 3.05, 2.85, 2.7, 2.6, 2.52), col: mb, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((3.35, 3.05, 2.85, 2.7, 2.6, 2.52).at(i)), 1.9, fill: mb) }
  dline(k, mi, (0, 10, 20, 30, 40, 50), (3.3, 3.05, 2.88, 2.72, 2.6, 2.5), col: mo, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((3.3, 3.05, 2.88, 2.72, 2.6, 2.5).at(i)), 1.9, fill: mo) }
  dline(k, mi, (0, 10, 20, 30, 40, 50), (4.79, 3.55, 3.2, 2.98, 2.82, 2.7), col: my, t: 1.0pt)
  for i in range(6) { circle((mi.x)((0, 10, 20, 30, 40, 50).at(i)), (mi.y)((4.79, 3.55, 3.2, 2.98, 2.82, 2.7).at(i)), 1.9, fill: my) }
  rect(797, 134, 905, 206, fill: white, stroke: st(ink, 0.6pt))
  legend(k, 805, 150, (("精度 0", mb), ("精度 1", mo), ("精度 2", my)), size: 6.5pt, gap: 16)
})
