// 图 2.12：机械阻抗 Z_m = R_m + jX_m 的复平面矢量（实部 R_m、虚部 X_m 与阻抗角 θ）
#set page(width: 14cm, height: 10.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 720
#let H = 540
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴（原点 (210, 465)）
  draw.line(P(210, 465), P(210, 20), stroke: 2pt + ink)
  draw.line(P(210, 20), P(202, 36), stroke: 2pt + ink)
  draw.line(P(210, 20), P(218, 36), stroke: 2pt + ink)
  draw.line(P(210, 465), P(670, 465), stroke: 2pt + ink)
  draw.line(P(670, 465), P(654, 458), stroke: 2pt + ink)
  draw.line(P(670, 465), P(654, 472), stroke: 2pt + ink)
  // 阻抗矢量
  let tip = (615, 38)
  draw.line(P(210, 465), P(tip.at(0), tip.at(1)), stroke: 2.4pt + ink)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) - 20, tip.at(1) + 8), stroke: 2.4pt + ink)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) - 6, tip.at(1) + 22), stroke: 2.4pt + ink)
  // 虚线投影
  draw.line(P(210, 38), P(tip.at(0), tip.at(1)), stroke: (paint: ink, thickness: 1.4pt, dash: (8pt, 6pt)))
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0), 465), stroke: (paint: ink, thickness: 1.4pt, dash: (8pt, 6pt)))
  // 矢量标注
  draw.content(P(420, 215), anchor: "center", text(size: 20pt, style: "italic", fill: ink)[$Z_m$])
  // 虚部表达式
  draw.content(P(80, 26), anchor: "center", text(size: 20pt, fill: ink)[$cal(I)m [Z_m] =$])
  draw.content(P(110, 76), anchor: "center", text(size: 20pt, fill: ink)[$omega m - (k \/ omega)$])
  // 实部表达式
  draw.content(P(540, 508), anchor: "center", text(size: 20pt, fill: ink)[$cal(R)e [Z_m] = R_m$])
  // 阻抗角公式
  draw.content(P(440, 408), anchor: "center", text(size: 20pt, fill: ink)[$theta = tan^(-1) [X_m \/ R_m]$])
})
