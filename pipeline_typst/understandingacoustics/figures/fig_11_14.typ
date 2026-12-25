// 图 11.14 球面波前曲率几何：R = 1.029 m、层厚 150 m 与高度 h
#set page(width: 10.2cm, height: 12.1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 408
#let H = 484
#let u = 10.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 竖直轴与水平基线
  draw.line(P(88, 10), P(88, 462), stroke: 1.5pt + ink)
  draw.line(P(12, 450), P(420, 450), stroke: 1.5pt + ink)
  // 弯曲波阵面（大圆弧）
  let arc = ()
  for k in range(60) {
    let t = k / 59
    let x = 96 + 308 * t
    let y = 440 - 135 * t * t
    arc.push(P(x, y))
  }
  draw.line(..arc, stroke: 1.6pt + ink, smooth: true)
  // 目标点与水平/竖直虚线
  let px = 366
  let py = 345
  draw.line(P(25, py), P(px, py), stroke: 1.1pt + ink, dash: "dashed")
  draw.line(P(px, py), P(px, 450), stroke: 1.1pt + ink, dash: "dashed")
  draw.content(P(200, 478), anchor: "center", text(size: 10pt)[150 m])
  // 半径线 R = 1.029
  draw.line(P(90, 55), P(px, py), stroke: 1.5pt + ink)
  draw.content(P(160, 128), anchor: "center", rotate(33deg, reflow: true, text(size: 10pt)[$R = 1.029$]))
  // 角度 θ 弧
  let ang = ()
  for k in range(15) {
    let a = 90deg - k * (24deg / 14)
    ang.push(P(88 + 85 * calc.cos(a), 55 + 85 * calc.sin(a)))
  }
  draw.line(..ang, stroke: 1.2pt + ink)
  draw.line(P(112, 132), P(132, 152), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(128, 165), anchor: "center", text(size: 11pt)[$theta$])
  // 高度 h 的双箭头
  draw.line(P(35, py + 6), P(35, 420), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(35, py - 6), P(35, 80), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(25, 235), anchor: "east", text(size: 11pt, style: "italic")[h])
})
