// =============================================================
// 图 ch21_fig17 —— Linux 一阶细化模型、精度 2 的 FMM 运行时
// 原图：ch21_fig17.jpg（1067×867）
// 说明：数据点按原图逐点量取并手工列入；CeTZ 中以 px→cm 统一缩放。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, mblue, orange, green, dred, gridc, mb, mo, my, axes, dline, legend, mapf

#let W = 1067
#let H = 867
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(W / 2, 36, "FMM 计算时间随 ka 变化（精度 2）", size: 10.5pt, weight: "bold")
  let m = mapf(150,95,1025,785,(0,500),(0,2600))
  axes(k, 150,95,1025,785,(0,500),(0,2600), xticks: (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), yticks: (0, 500, 1000, 1500, 2000, 2500), xlabel: "ka", ylabel: "FMM 计算时间（秒）", label-size: 9pt, tick-size: 8pt, title-size: 10.5pt, ylab-pad: 105)
  dline(k, m, (0, 2.5, 5, 10, 20, 30, 40, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (73.3, 275, 280, 287, 295, 302, 308, 312, 420, 560, 690, 820, 990, 1200, 1500, 1800, 2450), col: mb, t: 1.1pt)
  for i in range(17) { circle((m.x)((0, 2.5, 5, 10, 20, 30, 40, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((73.3, 275, 280, 287, 295, 302, 308, 312, 420, 560, 690, 820, 990, 1200, 1500, 1800, 2450).at(i)), 2.6, fill: mb) }
  rect(327,117,718,498, fill: white, stroke: none)
  let mi = mapf(330,120,715,495,(0,50),(0,2340.0))
  axes(k, 330,120,715,495,(0,50),(0,2340.0), xticks: (0,10,20,30,40,50), yticks: (0,780,1560,2340), xlabel: "ka", ylabel: "FMM 计算时间（秒）", tick-size: 7pt, label-size: 8pt, lw: 0.6pt, ylab-pad: 60, xlab-pad: 22)
  dline(k, mi, (0, 2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5, 50), (73.3, 277.25, 282, 279.25, 284, 288.75, 286, 290.75, 295.5, 292.75, 297.5, 302.25, 299.5, 304.25, 309, 306.25, 311, 315.75, 313, 317.75, 322.5), col: mb, t: 1.1pt)
  for i in range(21) { circle((mi.x)((0, 2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5, 50).at(i)), (mi.y)((73.3, 277.25, 282, 279.25, 284, 288.75, 286, 290.75, 295.5, 292.75, 297.5, 302.25, 299.5, 304.25, 309, 306.25, 311, 315.75, 313, 317.75, 322.5).at(i)), 2.0, fill: mb) }
})
