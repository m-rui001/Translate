// 图 9.10  四极杆电极轮廓（等势线 ±V1、±V2）的对称实现示意
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 3.6cm, height: 4.27cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 86
#let H = 102
#let u = 3.6 / W
#let P(x, y) = (x * u, -y * u)
// 双曲线电极轮廓（象限内 y = a/x 的近似曲线）
#let branch(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#4a5fb5"), thickness: 0.8pt))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴（虚线）
  draw.line(P(0, 58), P(86, 58), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(68, 102), P(68, 0), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.content(P(83, 52), anchor: "south", text(6pt)[$x$])
  draw.content(P(72, 4), anchor: "west", text(6pt)[$y$])
  // 第二象限：两条上翘的负电势极面
  branch(((8, 40), (18, 34), (30, 26), (42, 16), (52, 4)))
  branch(((20, 42), (30, 36), (42, 28), (50, 22), (58, 12)))
  // 第四象限：两条下凹的正电势极面
  branch(((12, 68), (22, 74), (32, 82), (42, 90), (50, 100)))
  branch(((28, 64), (38, 68), (48, 76), (56, 84), (62, 96)))
  // 标注
  draw.content(P(20, 22), anchor: "center", text(6pt)[$-V_2$])
  draw.content(P(42, 32), anchor: "center", text(6pt)[$-V_1$])
  draw.content(P(40, 70), anchor: "center", text(6pt)[$V_1$])
  draw.content(P(20, 84), anchor: "center", text(6pt)[$V_2$])
})
