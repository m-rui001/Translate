// 图 4.14：串并联电阻网络与支路电流（R1、R2 并联后与 R3 串联）
#set page(width: 15cm, height: 4.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1570.0
#let PH = 448.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 水平电阻矩形
#let resistor(x0, x1, cy, h: 110) = {
  draw.rect(P(x0, cy - h / 2), P(x1, cy + h / 2), stroke: 1.2pt, fill: white)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左右引线
  draw.line(P(15, 235), P(125, 235), stroke: 1.2pt)
  draw.line(P(1230, 235), P(1555, 235), stroke: 1.2pt)

  // 左竖线与上支路：R1 — R3
  draw.line(P(125, 130), P(125, 360), stroke: 1.2pt)
  draw.line(P(125, 130), P(350, 130), stroke: 1.2pt)
  resistor(350, 570, 130)
  draw.line(P(570, 130), P(790, 130), stroke: 1.2pt)
  resistor(790, 1010, 130)
  draw.line(P(1010, 130), P(1230, 130), stroke: 1.2pt)
  draw.line(P(1230, 130), P(1230, 360), stroke: 1.2pt)

  // 下支路：R2
  draw.line(P(125, 360), P(600, 360), stroke: 1.2pt)
  resistor(600, 820, 360)
  draw.line(P(820, 360), P(1230, 360), stroke: 1.2pt)

  // 电流箭头
  draw.line(P(165, 80), P(285, 80), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(225, 40), anchor: "center", text(size: 16pt)[$i_1$])
  draw.line(P(255, 315), P(365, 315), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(310, 275), anchor: "center", text(size: 16pt)[$i_2$])
  draw.line(P(1070, 80), P(1190, 80), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(1130, 40), anchor: "center", text(size: 16pt)[$i_3$])

  // 元件标签
  draw.content(P(460, 55), anchor: "center", text(size: 16pt)[$R_1$])
  draw.content(P(900, 55), anchor: "center", text(size: 16pt)[$R_3$])
  draw.content(P(710, 270), anchor: "center", text(size: 16pt)[$R_2$])
})
