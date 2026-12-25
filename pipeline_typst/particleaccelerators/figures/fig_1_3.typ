// 图 1.3  ZGOUBI 中的 Y、T、Z、P 坐标与参考轨迹（圆弧）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 213
#let H = 150
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 参考曲线（圆弧，从左下向右上）
  draw.line(P(4, 116), P(40, 112), P(80, 100), P(120, 82), P(160, 62), P(196, 36), P(210, 22),
    stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.content(P(70, 136), anchor: "center", text(9pt)[参考])
  // 起点 O 与坐标轴
  draw.circle(P(38, 113), radius: 0.09, fill: black, stroke: none)
  draw.content(P(20, 128), anchor: "center", text(9pt)[$O$])
  draw.line(P(38, 113), P(38, 78), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(36, 70), anchor: "center", text(9pt)[$Z$])
  draw.line(P(38, 113), P(72, 108), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(78, 108), anchor: "center", text(9pt)[$X$])
  draw.line(P(38, 113), P(58, 96), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(62, 104), anchor: "center", text(9pt)[$Y$])
  // 中间点 M（参考弧上的点）及局部坐标架
  draw.circle(P(96, 89), radius: 0.09, fill: black, stroke: none)
  draw.content(P(86, 78), anchor: "center", text(9pt)[$M$])
  draw.line(P(96, 89), P(96, 56), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(94, 50), anchor: "center", text(8pt)[$Z$])
  draw.line(P(96, 89), P(128, 84), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(132, 84), anchor: "center", text(8pt)[$X$])
  draw.line(P(96, 89), P(116, 72), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(120, 74), anchor: "center", text(8pt)[$Y$])
  // 切线方向箭头与角度 T、P 标注
  draw.line(P(96, 89), P(148, 46), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(112, 62), anchor: "center", text(8pt)[$T$])
  draw.content(P(152, 42), anchor: "center", text(8pt)[$P$])
})
