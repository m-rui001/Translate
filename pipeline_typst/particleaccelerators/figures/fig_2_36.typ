// 图 2.36  四幅相空间嵌套等值线/环状分布图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 4.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 327
#let H = 104
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let box(ox) = {
  draw.rect(P(ox, 24), P(ox + 74, 86), stroke: (paint: black, thickness: 0.4pt), fill: none)
  draw.line(P(ox + 37, 24), P(ox + 37, 86), stroke: (paint: black, thickness: 0.25pt, dash: "dotted"))
  draw.line(P(ox, 55), P(ox + 74, 55), stroke: (paint: black, thickness: 0.25pt, dash: "dotted"))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for ox in (6, 88, 170, 250) { box(ox) }
  // 各面板嵌套矩形/菱形等值线
  for k in range(4) {
    let d = 6 + k * 7
    draw.rect(P(43 - d, 55 - d * 0.65), P(43 + d, 55 + d * 0.65), stroke: (paint: rgb("#333"), thickness: 0.35pt))
    draw.line(P(125 - d, 55), P(125, 55 - d * 0.65), P(125 + d, 55), P(125, 55 + d * 0.65), P(125 - d, 55),
      stroke: (paint: rgb("#333"), thickness: 0.35pt))
    draw.circle(P(207, 55), radius: d * u * 0.9, stroke: (paint: rgb("#333"), thickness: 0.35pt))
    draw.rect(P(287 - d, 55 - d * 0.65), P(287 + d, 55 + d * 0.65), stroke: (paint: rgb("#333"), thickness: 0.35pt))
  }
  // 点状填充
  for k in range(30) {
    let t = k / 30 * 2 * calc.pi
    draw.circle(P(43 + 22 * calc.cos(t) * 0.85, 55 + 16 * calc.sin(t)), radius: 0.55 * u, fill: black, stroke: none)
    draw.circle(P(125 + 24 * calc.cos(t), 55 + 15 * calc.sin(t) * (0.5 + 0.5 * calc.abs(calc.sin(2 * t)))), radius: 0.55 * u, fill: black, stroke: none)
    draw.circle(P(287 + 24 * calc.cos(t), 55 + 15 * calc.sin(t) * (0.5 + 0.5 * calc.abs(calc.sin(2 * t)))), radius: 0.55 * u, fill: black, stroke: none)
  }
})
