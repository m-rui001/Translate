// ============================================================
//  ch4_fig4_5_right —— 图 4.5 Raw fECG
//  原图尺寸 927×978 px；二维聚类散点图（按原图聚类位置、颜色与标记形状重绘）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 927
#let H = 978
#let u = 0.01758cm
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  // 各簇半透明背景
  p-ellipse(u, 389.0, 387.5, 21.0, 247.5, fill: rgb("#5b8fd0").transparentize(78%), stroke: none)
  p-ellipse(u, 390.0, 402.5, 24.0, 152.5, fill: rgb("#f2a64a").transparentize(78%), stroke: none)
  p-ellipse(u, 763.0, 438.5, 27.0, 36.5, fill: rgb("#3d9a3d").transparentize(78%), stroke: none)
  // 散点标记
  p-circle(u, 385, 150, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 395, 175, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 378, 200, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 392, 225, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 400, 250, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 382, 275, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 394, 300, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 386, 330, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 398, 360, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 384, 390, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 396, 420, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 390, 455, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 400, 490, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 388, 525, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 394, 560, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 382, 595, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-circle(u, 394, 625, 5.2, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-line(u, ((371,256),(381,256),(376,265)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((387,281),(397,281),(392,290)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((399,306),(409,306),(404,315)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((375,341),(385,341),(380,350)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((385,376),(395,376),(390,385)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((395,406),(405,406),(400,415)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((373,436),(383,436),(378,445)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((387,471),(397,471),(392,480)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((379,506),(389,506),(384,515)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-line(u, ((393,541),(403,541),(398,550)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-text(u, 760, 430, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-text(u, 778, 448, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-text(u, 746, 448, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-text(u, 770, 412, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-text(u, 755, 465, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-text(u, 780, 420, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-frame(u, 355, 140, 895, 740)
  p-xticks(u, (395,555,715,875), ([−0.02956],[−0.00957],[0.01042],[0.03041]), 740, fs: 13pt, len: 6, label-dy: 8)
  p-yticks(u, (150,213,276,339,402,465,528,591,654,717), ([0.12],[0.10],[0.08],[0.06],[0.04],[0.02],[0.00],[−0.02],[−0.04],[]), 355, fs: 13pt, len: 6, label-dx: 8)
  p-text(u, 625.0, 126, [父母心电抑制后的心电], size: 16pt, anchor: "south")
  p-text(u, 625.0, 774, [Dim1], size: 14pt, anchor: "north")
  p-text(u, 311, 440, [Dim2], size: 14pt, anchor: "center", angle: -90deg)
  p-rect(u, 385, 760, 750, 830, fill: white, stroke: 0.7pt + rgb("#cccccc"))
  p-circle(u, 413.0, 777.5, 5, fill: none, stroke: 1.3pt + rgb("#5b8fd0"))
  p-text(u, 427.0, 777.5, [聚类 0], size: 12.5pt, anchor: "west")
  p-line(u, ((590.5,773.5),(600.5,773.5),(595.5,782.5)), color: rgb("#f2a64a"), thickness: 1.3pt, closed: true)
  p-text(u, 609.5, 777.5, [聚类 1], size: 12.5pt, anchor: "west")
  p-text(u, 413.0, 812.5, [✱], size: 15pt, fill: rgb("#3d9a3d"), anchor: "center")
  p-text(u, 427.0, 812.5, [聚类 2], size: 12.5pt, anchor: "west")
})
