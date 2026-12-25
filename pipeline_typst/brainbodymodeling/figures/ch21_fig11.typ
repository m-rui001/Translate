// =============================================================
// 图 ch21_fig11 —— Linux 原始 CAD 模型、精度 0 的 FMM 运行时
// 原图：ch21_fig11.jpg（1075×867）
// 说明：数据点按原图逐点量取并手工列入；CeTZ 中以 px→cm 统一缩放。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, mblue, orange, green, dred, gridc, mb, mo, my, axes, dline, legend, mapf

#let W = 1075
#let H = 867
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(W / 2, 36, "FMM 计算时间随 ka 变化（精度 0）", size: 10.5pt, weight: "bold")
  let m = mapf(150,95,1025,785,(0,500),(0,1000))
  axes(k, 150,95,1025,785,(0,500),(0,1000), xticks: (0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), yticks: (0, 200, 400, 600, 800, 1000), xlabel: "ka", ylabel: "FMM 计算时间（秒）", label-size: 9pt, tick-size: 8pt, title-size: 10.5pt, ylab-pad: 105)
  dline(k, m, (0, 2.5, 5, 10, 20, 30, 40, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500), (5.14, 16.5, 16.9, 17.5, 18.2, 18.7, 19.1, 19.5, 30, 55, 85, 135, 205, 310, 450, 660, 940), col: mb, t: 1.1pt)
  for i in range(17) { circle((m.x)((0, 2.5, 5, 10, 20, 30, 40, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500).at(i)), (m.y)((5.14, 16.5, 16.9, 17.5, 18.2, 18.7, 19.1, 19.5, 30, 55, 85, 135, 205, 310, 450, 660, 940).at(i)), 2.6, fill: mb) }
  rect(327,117,718,498, fill: white, stroke: none)
  let mi = mapf(330,120,715,495,(0,50),(0,900.0))
  axes(k, 330,120,715,495,(0,50),(0,900.0), xticks: (0,10,20,30,40,50), yticks: (0,300,600,900), xlabel: "ka", ylabel: "FMM 计算时间（秒）", tick-size: 7pt, label-size: 8pt, lw: 0.6pt, ylab-pad: 60, xlab-pad: 22)
  dline(k, mi, (0, 2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5, 50), (5.14, 16.65, 17.05, 16.7, 17.1, 17.5, 17.15, 17.55, 17.95, 17.6, 18, 18.4, 18.05, 18.45, 18.85, 18.5, 18.9, 19.3, 18.95, 19.35, 19.75), col: mb, t: 1.1pt)
  for i in range(21) { circle((mi.x)((0, 2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5, 50).at(i)), (mi.y)((5.14, 16.65, 17.05, 16.7, 17.1, 17.5, 17.15, 17.55, 17.95, 17.6, 18, 18.4, 18.05, 18.45, 18.85, 18.5, 18.9, 19.3, 18.95, 19.35, 19.75).at(i)), 2.0, fill: mb) }
})
