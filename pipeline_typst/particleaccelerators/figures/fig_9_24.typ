// 图 9.21  同步辐射电场脉冲几何：两段偶极子、观察方向 φ（α/2 与 d、l 定义）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9cm, height: 2.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 213
#let H = 69
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两段黑色偶极子（左上与右下，呈梯形错位）
  draw.rect(P(74, 10), P(106, 38), fill: black, stroke: none)
  draw.rect(P(144, 36), P(178, 66), fill: black, stroke: none)
  // 基准点线与轨迹（点线）
  draw.line(P(12, 24), P(74, 24), stroke: (paint: black, thickness: 0.5pt, dash: "dotted"))
  draw.line(P(22, 66), P(74, 38), P(144, 36), P(206, 8), stroke: (paint: black, thickness: 0.5pt, dash: "dotted"))
  // 观察方向虚线（右上方）
  draw.line(P(178, 48), P(208, 20), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  // 尺寸标注 l 与 d
  draw.line(P(74, 44), P(106, 44), stroke: 0.4pt)
  draw.line(P(74, 41), P(74, 47), stroke: 0.4pt)
  draw.line(P(106, 41), P(106, 47), stroke: 0.4pt)
  draw.content(P(90, 52), anchor: "center", text(7pt)[$l$])
  draw.line(P(108, 24), P(142, 24), stroke: 0.4pt)
  draw.line(P(108, 21), P(108, 27), stroke: 0.4pt)
  draw.line(P(142, 21), P(142, 27), stroke: 0.4pt)
  draw.content(P(124, 16), anchor: "center", text(7pt)[$d$])
  // 角度 α/2 与 φ
  draw.line(P(16, 66), P(16, 40), stroke: 0.4pt)
  draw.line(P(16, 50), P(31, 56), stroke: 0.4pt)
  draw.content(P(24, 40), anchor: "center", text(7pt)[$α \/ 2$])
  draw.content(P(196, 48), anchor: "center", text(7pt)[$φ$])
  draw.line(P(190, 22), P(190, 46), stroke: 0.4pt)
  // 文字说明
  draw.content(P(160, 5), anchor: "north", text(8pt)[朝向\
    observer])
  draw.content(P(2, 68), anchor: "south", text(8pt)[粒子\
    轨迹])
})
