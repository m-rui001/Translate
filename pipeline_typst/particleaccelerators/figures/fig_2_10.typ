// 图 2.10  工作坐标系 (O; s, x, y)：左“轨迹长度”、右“飞行时间”随纵坐标的抛物线关系
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 326
#let H = 118
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let panel(ox, title) = {
  // 外框
  draw.rect(P(ox, 24), P(ox + 154, 104), stroke: (paint: black, thickness: 0.5pt), fill: none)
  // 坐标轴与刻度
  for i in range(6) {
    let x = ox + 10 + i * 28
    draw.line(P(x, 104), P(x, 100), stroke: 0.4pt)
    draw.content(P(x, 111), anchor: "center", text(4.5pt)[#(i * 2)])
  }
  for i in range(6) {
    let y = 104 - i * 16
    draw.line(P(ox, y), P(ox + 4, y), stroke: 0.4pt)
    draw.content(P(ox - 3, y), anchor: "east", text(4.5pt)[#(i * 0.2)])
  }
  draw.content(P(ox + 4, 20), anchor: "west", text(4.5pt)[#title])
  draw.content(P(ox + 70, 4), anchor: "center", text(4.5pt)[$S$ / m])
  draw.content(P(ox - 8, 62), anchor: "center", text(4.5pt, rotate(-90deg)[$x$ / cm]))
  // 抛物线：x = 0.9 * ((s-5)/5)^2
  let pts = ()
  for k in range(21) {
    let s = k / 2
    let yy = 0.9 * ((s - 5) / 5) * ((s - 5) / 5)
    pts.push(P(ox + 10 + s * 14, 104 - yy * 80))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.7pt))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(8, [轨迹])
  panel(174, [飞行时间])
})
