// ============================================================
//  ch4_fig4_6_left —— 图 4.6（左）各聚类在健康、中度缺血与重度缺血组中的累积百分比
//  原图尺寸 847×559 px；百分比堆叠柱状图，柱高按原图逐段量取。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 847
#let H = 559
#let u = 0.01924cm
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  // 水平网格线
  p-line(u, ((125,329.2),(597,329.2)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((125,263.4),(597,263.4)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((125,197.6),(597,197.6)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((125,131.8),(597,131.8)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((125,66.0),(597,66.0)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  // 堆叠柱（自下而上）
  p-rect(u, 169, 66.0, 245, 395.0, fill: rgb("#004d3f"), stroke: none)
  p-rect(u, 324, 246.0, 402, 395.0, fill: rgb("#1e88e5"), stroke: none)
  p-rect(u, 324, 145.9, 402, 246.0, fill: rgb("#ffc107"), stroke: none)
  p-rect(u, 324, 138.1, 402, 145.9, fill: rgb("#004d3f"), stroke: none)
  p-rect(u, 324, 68.0, 402, 138.1, fill: rgb("#d81b60"), stroke: none)
  p-rect(u, 480, 198.9, 557, 395.0, fill: rgb("#1e88e5"), stroke: none)
  p-rect(u, 480, 181.8, 557, 198.9, fill: rgb("#ffc107"), stroke: none)
  p-rect(u, 480, 173.6, 557, 181.8, fill: rgb("#004d3f"), stroke: none)
  p-rect(u, 480, 70.6, 557, 173.6, fill: rgb("#d81b60"), stroke: none)
  p-frame(u, 125, 48, 597, 397)
  p-yticks(u, (395.0,329.2,263.4,197.6,131.8,66.0), ([0],[20],[40],[60],[80],[100]), 125, fs: 14pt, len: 6, label-dx: 8)
  p-text(u, 207.0, 409.0, [健康], size: 14pt, anchor: "north")
  p-text(u, 363.0, 409.0, [中度\ 缺血], size: 14pt, anchor: "north")
  p-text(u, 518.5, 409.0, [重度\ 缺血], size: 14pt, anchor: "north")
  p-text(u, 53, 222, [累计百分比\ In 每聚类 (%)], size: 14pt, anchor: "center", angle: -90deg)
  p-rect(u, 110, 22, 140, 38, fill: rgb("#1e88e5"), stroke: none)
  p-text(u, 148, 30, [聚类 0], size: 13pt, anchor: "west")
  p-rect(u, 251, 22, 281, 38, fill: rgb("#ffc107"), stroke: none)
  p-text(u, 289, 30, [聚类 1], size: 13pt, anchor: "west")
  p-rect(u, 392, 22, 422, 38, fill: rgb("#004d3f"), stroke: none)
  p-text(u, 430, 30, [聚类 2], size: 13pt, anchor: "west")
  p-rect(u, 533, 22, 563, 38, fill: rgb("#d81b60"), stroke: none)
  p-text(u, 571, 30, [聚类 3], size: 13pt, anchor: "west")
})
