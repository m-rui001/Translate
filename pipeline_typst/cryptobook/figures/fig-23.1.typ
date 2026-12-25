// 图 23.1：三方 MPC 函数 f 的输入输出示例（P1 提供 x1,x2；P2 无输入；P3 提供 x3）
#set page(width: 10cm, height: 10 * 176 / 640 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let u = W / 640.0
#let P(x, y) = (x * u, -y * u)
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))

#canvas({
  draw.rect(P(0, 0), P(640, 176), fill: white, stroke: none)
  // f 方框（带右下阴影）
  draw.rect(P(253, 39), P(403, 175), fill: black, stroke: none)
  draw.rect(P(249, 35), P(399, 171), fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.content(P(324, 103), text(size: 22pt)[$f$], anchor: "center")
  // 三个参与方的输入
  draw.content(P(68, 62), text(size: 11pt)[$P_1$], anchor: "center")
  draw.content(P(138, 62), text(size: 11pt)[$x_1, x_2$], anchor: "center")
  arr(180, 62, 249, 62)
  draw.content(P(68, 105), text(size: 11pt)[$P_2$], anchor: "center")
  arr(180, 105, 249, 105)
  draw.content(P(68, 148), text(size: 11pt)[$P_3$], anchor: "center")
  draw.content(P(138, 148), text(size: 11pt)[$x_3$], anchor: "center")
  arr(180, 148, 249, 148)
  // 三个参与方的输出
  arr(399, 62, 470, 62)
  draw.content(P(485, 62), text(size: 11pt)[$y_1, y_2$], anchor: "west")
  arr(399, 105, 470, 105)
  draw.content(P(485, 105), text(size: 11pt)[$y_1$], anchor: "west")
  arr(399, 148, 470, 148)
  draw.content(P(485, 148), text(size: 11pt)[无输出], anchor: "west")
})
