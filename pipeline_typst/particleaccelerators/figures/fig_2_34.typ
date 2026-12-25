// 图 2.34  四幅相空间分布图（密集点云：X 形与同心环）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 4.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 104
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let frame(ox, oy, w, h, title) = {
  draw.rect(P(ox, oy), P(ox + w, oy + h), stroke: (paint: black, thickness: 0.4pt), fill: none)
  draw.line(P(ox + w / 2, oy), P(ox + w / 2, oy + h), stroke: (paint: black, thickness: 0.25pt, dash: "dotted"))
  draw.line(P(ox, oy + h / 2), P(ox + w, oy + h / 2), stroke: (paint: black, thickness: 0.25pt, dash: "dotted"))
  draw.content(P(ox + w / 2, oy - 4), anchor: "center", text(4pt)[#title])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  frame(8, 22, 70, 62, [(a)])
  frame(88, 22, 70, 62, [(b)])
  frame(168, 22, 70, 62, [(c)])
  frame(248, 22, 70, 62, [(d)])
  // (a) 密集点云填充的多边形带（X 形交叉）
  for k in range(10) {
    let t = k / 9
    let c = 8 + 35 + (t - 0.5) * 4
    draw.line(P(12 + t * 62, 26 + t * 8), P(12 + (1 - t) * 62, 26 + t * 8),
      stroke: (paint: rgb("#333"), thickness: 0.3pt))
  }
  // 用密集短划模拟散点
  for k in range(60) {
    let t = k / 59
    let a = (t - 0.5) * 2
    draw.circle(P(43 + 30 * a, 53 - 22 * a * (1 - calc.abs(a)) - 12 * calc.sin(t * 6)), radius: 0.5 * u, fill: black, stroke: none)
    draw.circle(P(43 + 30 * a, 53 + 20 * a * (1 - calc.abs(a)) + 10 * calc.sin(t * 7)), radius: 0.5 * u, fill: black, stroke: none)
    draw.circle(P(123 + 30 * a, 53 - 22 * a * (0.4 + calc.abs(a))), radius: 0.5 * u, fill: black, stroke: none)
    draw.circle(P(123 + 30 * a, 53 + 22 * a * (0.4 + calc.abs(a))), radius: 0.5 * u, fill: black, stroke: none)
  }
  // (c)(d) 同心环
  for k in range(4) {
    let r = 6 + k * 7
    draw.circle(P(203, 53), radius: r * u, stroke: (paint: black, thickness: 0.4pt))
    draw.circle(P(283, 53), radius: r * u, stroke: (paint: black, thickness: 0.4pt))
  }
  for k in range(16) {
    let t = k / 16 * 2 * calc.pi
    draw.circle(P(203 + 26 * calc.cos(t), 53 + 21 * calc.sin(t)), radius: 0.5 * u, fill: black, stroke: none)
    draw.circle(P(283 + 26 * calc.cos(t), 53 + 21 * calc.sin(t)), radius: 0.5 * u, fill: black, stroke: none)
    draw.circle(P(203 + 13 * calc.cos(t), 53 + 11 * calc.sin(t)), radius: 0.5 * u, fill: black, stroke: none)
    draw.circle(P(283 + 13 * calc.cos(t), 53 + 11 * calc.sin(t)), radius: 0.5 * u, fill: black, stroke: none)
  }
})
