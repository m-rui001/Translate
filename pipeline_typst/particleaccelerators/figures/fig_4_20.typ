// 图 4.20  双纵轴图：R 与 T_RF 随半径的演化（蓝色点线两条）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 6.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt)
#let W = 256
#let H = 156
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(34, 14), P(210, 128), stroke: 0.5pt, fill: none)
  // 横轴 R 0.1..0.7
  for k in range(7) {
    let x = 34 + k * 29.3
    draw.line(P(x, 128), P(x, 123), stroke: 0.4pt)
    draw.content(P(x, 136), anchor: "center", text(4.2pt)[#(0.1 + k * 0.1)])
  }
  // 左轴 T_RF 7.6311..7.6319
  for k in range(5) {
    let y = 128 - k * 27
    draw.line(P(34, y), P(39, y), stroke: 0.4pt)
    draw.content(P(30, y), anchor: "east", text(3.6pt)[#(7.6311 + k * 0.0002)])
  }
  // 右轴 7.6311..7.6319
  for k in range(5) {
    let y = 128 - k * 27
    draw.line(P(210, y), P(205, y), stroke: 0.4pt)
    draw.content(P(214, y), anchor: "west", text(3.6pt)[#(7.6311 + k * 0.0002)])
  }
  draw.content(P(122, 150), anchor: "center", text(5pt)[$R$ [m]])
  // 蓝色上升曲线（R）
  let b1 = ()
  for k in range(41) {
    let t = k / 40
    b1.push(P(40 + t * 160, 120 - 96 * calc.pow(t, 0.55)))
  }
  draw.line(..b1, stroke: (paint: blue, thickness: 0.6pt))
  for k in range(10) {
    let t = (k + 0.5) / 10
    draw.circle(P(40 + t * 160, 120 - 96 * calc.pow(t, 0.55)), radius: 0.8 * u, fill: blue, stroke: none)
  }
  // 蓝色下降曲线（T_RF）
  let b2 = ()
  for k in range(41) {
    let t = k / 40
    b2.push(P(40 + t * 160, 40 + 84 * calc.pow(t, 0.7)))
  }
  draw.line(..b2, stroke: (paint: blue, thickness: 0.6pt))
  // 图例
  draw.content(P(160, 60), anchor: "west", text(3.8pt)[$T_("RF")$])
  draw.content(P(160, 74), anchor: "west", text(3.8pt)[$E$])
})
