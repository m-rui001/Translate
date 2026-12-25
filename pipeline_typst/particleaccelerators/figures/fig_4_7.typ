// 图 4.7  轨道几何：R、ρ、O，蓝/红过渡曲线与局部坐标 ζ
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 9.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 213
#let H = 172
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 圆心 O
  draw.circle(P(120, 146), radius: 1 * u, fill: black, stroke: none)
  draw.content(P(128, 154), anchor: "center", text(8pt)[$O$])
  // 斜参考线（过 O 的半径）
  draw.line(P(120, 146), P(148, 60), stroke: 0.5pt)
  draw.line(P(120, 146), P(60, 80), stroke: 0.5pt)
  draw.content(P(104, 112), anchor: "center", text(8pt)[$R$])
  draw.content(P(132, 92), anchor: "center", text(8pt)[$r$])
  // 弯转轨道（蓝→紫，自左向右上）
  let pts = ()
  for k in range(31) {
    let t = k / 30
    let x = 44 + t * 120
    let y = 58 - 22 * calc.sin(t * calc.pi) + 16 * t
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: blue, thickness: 0.8pt))
  // 红色曲线（从左上陡降）
  let rp = ()
  for k in range(21) {
    let t = k / 20
    rp.push(P(66 + t * 26, 12 + 50 * t * t))
  }
  draw.line(..rp, stroke: (paint: red, thickness: 0.8pt))
  // 竖直/水平参考线
  draw.line(P(112, 12), P(112, 150), stroke: (paint: rgb("#222"), thickness: 0.4pt, dash: "dashed"))
  draw.line(P(40, 76), P(160, 70), stroke: 0.4pt)
  // 交点与标注
  draw.circle(P(98, 44), radius: 1 * u, fill: black, stroke: none)
  draw.content(P(88, 38), anchor: "center", text(7pt)[$zeta$])
  draw.content(P(130, 36), anchor: "center", text(8pt)[$P$])
  draw.content(P(150, 66), anchor: "center", text(7pt)[$n, N$])
})
