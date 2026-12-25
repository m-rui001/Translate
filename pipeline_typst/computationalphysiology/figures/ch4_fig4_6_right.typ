// ============================================================
//  ch4_fig4_6_right —— 图 4.6（右）各聚类在健康、中度缺血与重度缺血组中的累积百分比
//  原图尺寸 766×547 px；百分比堆叠柱状图，柱高按原图逐段量取。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 766
#let H = 547
#let u = 0.02128cm
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  // 水平网格线
  p-line(u, ((117,365.0),(640,365.0)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((117,292.0),(640,292.0)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((117,219.0),(640,219.0)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((117,146.0),(640,146.0)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  p-line(u, ((117,73.0),(640,73.0)), color: rgb("#bdbdbd"), thickness: 0.7pt)
  // 堆叠柱（自下而上）
  p-rect(u, 166, 82.1, 251, 438.0, fill: rgb("#ffc107"), stroke: none)
  p-rect(u, 166, 73.0, 251, 82.1, fill: rgb("#004d3f"), stroke: none)
  p-rect(u, 338, 366.8, 424, 438.0, fill: rgb("#1e88e5"), stroke: none)
  p-rect(u, 338, 270.5, 424, 366.8, fill: rgb("#ffc107"), stroke: none)
  p-rect(u, 338, 75.2, 424, 270.5, fill: rgb("#004d3f"), stroke: none)
  p-rect(u, 511, 228.9, 597, 438.0, fill: rgb("#1e88e5"), stroke: none)
  p-rect(u, 511, 161.7, 597, 228.9, fill: rgb("#ffc107"), stroke: none)
  p-rect(u, 511, 74.1, 597, 161.7, fill: rgb("#004d3f"), stroke: none)
  p-frame(u, 117, 53, 640, 440)
  p-yticks(u, (438.0,365.0,292.0,219.0,146.0,73.0), ([0],[20],[40],[60],[80],[100]), 117, fs: 14pt, len: 6, label-dx: 8)
  p-text(u, 208.5, 452.0, [健康], size: 14pt, anchor: "north")
  p-text(u, 381.0, 452.0, [中度\ 缺血], size: 14pt, anchor: "north")
  p-text(u, 554.0, 452.0, [重度\ 缺血], size: 14pt, anchor: "north")
  p-text(u, 45, 246, [累计百分比\ In 每聚类 (%)], size: 14pt, anchor: "center", angle: -90deg)
  p-rect(u, 100, 24, 130, 40, fill: rgb("#1e88e5"), stroke: none)
  p-text(u, 138, 32, [聚类 0], size: 13pt, anchor: "west")
  p-rect(u, 241, 24, 271, 40, fill: rgb("#ffc107"), stroke: none)
  p-text(u, 279, 32, [聚类 1], size: 13pt, anchor: "west")
  p-rect(u, 382, 24, 412, 40, fill: rgb("#004d3f"), stroke: none)
  p-text(u, 420, 32, [聚类 2], size: 13pt, anchor: "west")
})
