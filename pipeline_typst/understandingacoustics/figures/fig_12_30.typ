// 图 12.30 圆柱形连续线源表面微元 dz 与远场点：坐标 x、y、z，矢量 R、r 与仰角 θ
#set page(width: 12.2cm, height: 12.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 541
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2c3fa8")
#let red = rgb("#b02a2a")

// 椭圆采样折线（CeTZ 0.5.3 无 draw.ellipse）
#let ell(cx, cy, rx, ry, n: 40) = range(n + 1).map(i => {
  let a = i * 360deg / n
  P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：z 向上，y 向右，x 向左下
  draw.line(P(195, 210), P(195, 15), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(195, 325), P(530, 325), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(195, 325), P(25, 480), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(195, 8), anchor: "center", text(size: 11pt)[$z$])
  draw.content(P(538, 325), anchor: "west", text(size: 11pt)[$y$])
  draw.content(P(16, 488), anchor: "east", text(size: 11pt)[$x$])
  // 圆柱体
  draw.rect(P(173, 70), P(217, 495), fill: white, stroke: 1.4pt + ink)
  draw.line(..ell(195, 70, 22, 6), close: true, stroke: 1.4pt + ink)
  // 底面椭圆弧
  draw.line(..(P(173, 492), P(195, 500), P(217, 492)), stroke: 1.4pt + ink)
  // 微元 dz（虚线椭圆）
  draw.line(..ell(195, 248, 22, 7), close: true, stroke: 1.2pt + ink, dash: "dashed")
  // dz 尺寸箭头
  draw.line(P(155, 240), P(155, 262), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(148, 250), anchor: "east", text(size: 10pt)[$d z$])
  // L/2 尺寸标注
  draw.line(P(95, 70), P(95, 325), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.line(P(108, 70), P(112, 70), stroke: 1pt + ink)
  draw.content(P(118, 195), anchor: "center", text(size: 11pt)[$L \/ 2$])
  draw.line(P(95, 325), P(95, 495), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.line(P(108, 495), P(112, 495), stroke: 1pt + ink)
  draw.content(P(118, 425), anchor: "center", text(size: 11pt)[$L \/ 2$])
  // 矢量 R（蓝，原点→远点）与 r（红，微元→远点）
  let T = (465, 20)
  draw.line(P(195, 325), P(T.at(0), T.at(1)), stroke: 1.4pt + blue, mark: (end: "stealth", fill: blue, scale: 0.75))
  draw.line(P(195, 248), P(T.at(0), T.at(1)), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.content(P(310, 150), anchor: "center", rotate(-42deg, reflow: true, text(size: 11pt, fill: blue)[$arrow(R)$]))
  draw.content(P(348, 130), anchor: "center", rotate(-42deg, reflow: true, text(size: 11pt, fill: red)[$arrow(r)$]))
  // θ 弧（y 轴与 R 之间）
  let arc = ()
  for k in range(13) {
    let a = 0deg + k * 5deg
    arc.push(P(195 + 130 * calc.cos(a), 325 - 130 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.1pt + ink)
  draw.line(P(345, 250), P(330, 235), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(335, 300), anchor: "center", text(size: 11pt)[$theta$])
})
