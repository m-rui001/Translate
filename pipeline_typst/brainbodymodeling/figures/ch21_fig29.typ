// =============================================================
// 图 ch21_fig29 —— Windows 二阶细化模型、精度 0 的 FMM 运行时
// 原图：ch21_fig29.jpg（1067×892）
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
  txt(W / 2, 36, "FMM 计算时间随 ka 变化（精度 0）", size: 10.5pt, weight: "bold")
  let m = mapf(150,95,1025,785,(0,50),(150,350))
  axes(k, 150,95,1025,785,(0,50),(150,350), xticks: (0, 10, 20, 30, 40, 50), yticks: (150, 200, 250, 300, 350), xlabel: "ka", ylabel: "FMM 计算时间（秒）", label-size: 9pt, tick-size: 8pt, title-size: 10.5pt, ylab-pad: 105)
  dline(k, m, (2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5), (180, 192, 205, 225, 232, 246, 260, 250, 225, 210, 200, 190, 196, 205, 190, 180, 181, 183, 205), col: mb, t: 1.1pt)
  for i in range(19) { circle((m.x)((2.5, 5, 7.5, 10, 12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.5, 35, 37.5, 40, 42.5, 45, 47.5).at(i)), (m.y)((180, 192, 205, 225, 232, 246, 260, 250, 225, 210, 200, 190, 196, 205, 190, 180, 181, 183, 205).at(i)), 2.6, fill: mb) }
})
