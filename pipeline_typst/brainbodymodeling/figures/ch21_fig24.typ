// =============================================================
// 图 ch21_fig24 —— Linux 一阶细化模型、精度 0 的平均峰值内存
// 原图：ch21_fig24.jpg（1067×892）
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
  txt(W / 2, 36, "内存占用随 ka 变化（精度 0）", size: 10.5pt, weight: "bold")
  let m = mapf(150,95,1025,785,(0,500),(0,10))
  axes(k, 150,95,1025,785,(0,500),(0,10), xticks: (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), yticks: (0, 2, 4, 6, 8, 10), xlabel: "ka", ylabel: "内存 (Gb)", label-size: 9pt, tick-size: 8pt, title-size: 10.5pt, ylab-pad: 105)
  dline(k, m, (0, 2.5, 5, 10, 20, 30, 40, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (3.5, 3.6, 3.62, 3.68, 3.8, 3.9, 4, 4.1, 4.6, 5, 5.5, 6.1, 6.8, 7.6, 8.2, 8.6, 8.9), col: mb, t: 1.1pt)
  for i in range(17) { circle((m.x)((0, 2.5, 5, 10, 20, 30, 40, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((3.5, 3.6, 3.62, 3.68, 3.8, 3.9, 4, 4.1, 4.6, 5, 5.5, 6.1, 6.8, 7.6, 8.2, 8.6, 8.9).at(i)), 2.6, fill: mb) }
  rect(327,117,718,498, fill: white, stroke: none)
  let mi = mapf(330,120,715,495,(0,50),(0,9.0))
  axes(k, 330,120,715,495,(0,50),(0,9.0), xticks: (0,10,20,30,40,50), yticks: (0,3,6,9), xlabel: "ka", ylabel: "内存 (Gb)", tick-size: 7pt, label-size: 8pt, lw: 0.6pt, ylab-pad: 60, xlab-pad: 22)
  dline(k, mi, (0, 2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5, 50), (3.5, 3.64, 3.71, 3.67, 3.74, 3.81, 3.77, 3.84, 3.92, 3.88, 3.95, 4.02, 3.98, 4.05, 4.13, 4.08, 4.16, 4.24, 4.19, 4.26, 4.34), col: mb, t: 1.1pt)
  for i in range(21) { circle((mi.x)((0, 2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5, 50).at(i)), (mi.y)((3.5, 3.64, 3.71, 3.67, 3.74, 3.81, 3.77, 3.84, 3.92, 3.88, 3.95, 4.02, 3.98, 4.05, 4.13, 4.08, 4.16, 4.24, 4.19, 4.26, 4.34).at(i)), 2.0, fill: mb) }
})
