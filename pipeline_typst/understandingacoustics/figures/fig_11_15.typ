// 图 11.15 深海声道中的会聚声线：源、声速剖面与 R1/R2 聚焦几何
#set page(width: 14cm, height: 5.39cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 431
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#b02a2a")
#let green = rgb("#2c7a3c")
#let blue = rgb("#2c3fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部声速轴
  draw.line(P(85, 25), P(1115, 25), stroke: 1.3pt + ink)
  for (v, x) in ((1500, 100), (1520, 130), (1540, 160)) {
    draw.line(P(x, 25), P(x, 33), stroke: 1pt + ink)
    draw.content(P(x - 8, 20), anchor: "east", text(size: 8pt)[#v])
  }
  draw.content(P(138, 8), anchor: "center", text(size: 10pt)[声源])
  // 左侧深度轴
  draw.line(P(85, 25), P(85, 400), stroke: 1.3pt + ink)
  for k in range(9) {
    let d = 400 + k * 400
    let y = 57 + k * 37.5
    draw.line(P(85, y), P(92, y), stroke: 0.9pt + ink)
    draw.content(P(80, y), anchor: "east", text(size: 7.5pt)[#d])
  }
  // 水平参考线：绿线（深度 240 m）与蓝线
  draw.line(P(90, 95), P(1110, 95), stroke: 1.1pt + green)
  draw.line(P(85, 145), P(1110, 145), stroke: 1.1pt + blue)
  draw.line(P(120, 395), P(1110, 395), stroke: 1.1pt + green)
  // 源点与左侧声速剖面折线
  draw.line(P(133, 35), P(133, 395), stroke: 1.4pt + ink)
  draw.line(..(P(90, 118), P(133, 35)), stroke: 1.4pt + ink)
  draw.line(..(P(90, 118), P(118, 395)), stroke: 1.4pt + ink)
  // 240 m 虚线
  draw.line(P(90, 118), P(220, 118), stroke: 0.8pt + ink, dash: "dashed")
  draw.line(P(150, 95), P(150, 118), stroke: 0.8pt + ink)
  draw.content(P(170, 108), anchor: "west", text(size: 7.5pt)[240 m])
  // 顶部 r1, r2, r3 刻度
  for (x, lab) in ((280, "$r_1$"), (430, "$r_2$"), (1110, "$r_3$")) {
    draw.line(P(x, 15), P(x, 45), stroke: 1.2pt + ink)
    draw.content(P(x, 8), anchor: "center", text(size: 9pt)[#lab])
  }
  // R1 双箭头与标注
  draw.line(P(280, 100), P(280, 315), stroke: 1.1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(288, 200), anchor: "west", text(size: 9pt)[$R_1$])
  // 黑色 V 形声线
  draw.line(P(182, 118), P(280, 315), P(434, 145), stroke: 1.3pt + ink)
  // 红色会聚声线：上拱后下弯
  let arc1 = ()
  for k in range(50) {
    let t = k / 49
    let x = 182 + (280 - 182) * t
    arc1.push(P(x, 118 - 23 * calc.sin(calc.pi * t)))
  }
  draw.line(..arc1, stroke: 1.2pt + red)
  let arc2 = ()
  for k in range(80) {
    let t = k / 79
    let x = 280 + (1110 - 280) * t
    let y = 95 + 300 * (t * t)
    arc2.push(P(x, y))
  }
  draw.line(..arc2, stroke: 1.2pt + red)
  // R2 双箭头
  draw.line(P(1110, 150), P(1110, 390), stroke: 1.1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(1100, 262), anchor: "east", text(size: 9pt)[$R_2$])
  // 角度弧 θ1（红）、θ2
  let a1 = ()
  for k in range(12) {
    let a = 90deg - k * 5deg
    a1.push(P(280 + 52 * calc.cos(a), 315 - 52 * calc.sin(a)))
  }
  draw.line(..a1, stroke: 1pt + red)
  draw.content(P(255, 260), anchor: "center", text(size: 8.5pt, fill: red)[$theta_1$])
  let a2 = ()
  for k in range(12) {
    let a = 90deg - k * 7deg
    a2.push(P(434 + 58 * calc.cos(a), 145 + 58 * calc.sin(a)))
  }
  draw.line(..a2, stroke: 1pt + red)
  draw.content(P(475, 200), anchor: "center", text(size: 8.5pt, fill: red)[$theta_2$])
  // 虚线法线
  draw.line(P(420, 125), P(465, 105), stroke: 0.9pt + ink, dash: "dashed")
})
