// 图 9.10：ε-不敏感回归带
#import "../fig_common.typ": *
#let W = 920
#let H = 716
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：x 90..900，y 10..610；x∈[-0.5,5.5]，y∈[0,11]
  let xm(v) = 90 + (v + 0.5) / 6 * (900 - 90)
  let ym(v) = 610 - v / 11 * (610 - 10)
  // 浅灰网格
  for t in (0, 1, 2, 3, 4, 5) { draw.line(P(xm(t), 10), P(xm(t), 610), stroke: (paint: rgb("#e2e2e2"), thickness: 0.8pt)) }
  for t in (2.5, 5.0, 7.5, 10.0) { draw.line(P(90, ym(t)), P(900, ym(t)), stroke: (paint: rgb("#e2e2e2"), thickness: 0.8pt)) }
  // 坐标轴
  draw.line(P(90, 10), P(90, 610), P(900, 610), stroke: (paint: black, thickness: 1.4pt))
  for t in (0, 1, 2, 3, 4, 5) {
    draw.line(P(xm(t), 610), P(xm(t), 622), stroke: 1pt)
    draw.content(P(xm(t), 648), text(font: sans-font, size: 14pt, str(t)), anchor: "center", padding: 0pt)
  }
  for t in (2.5, 5.0, 7.5, 10.0) {
    draw.line(P(90, ym(t)), P(78, ym(t)), stroke: 1pt)
    draw.content(P(62, ym(t)), text(font: sans-font, size: 13pt, str(t)), anchor: "east", padding: 0pt)
  }
  draw.content(P(660, 690), text(font: sans-font, size: 20pt, "x"), anchor: "center", padding: 0pt)
  draw.content(P(30, 300), [f(x)], anchor: "center", padding: 0pt)
  // f(x) 直线与 ε 带
  let g(v) = 3.0 + 1.1 * v
  draw.line(P(xm(-0.5), ym(g(-0.5))), P(xm(5.5), ym(g(5.5))), stroke: (paint: rgb("#1f6fb5"), thickness: 3pt))
  draw.line(P(xm(-0.5), ym(g(-0.5) + 1.2)), P(xm(5.5), ym(g(5.5) + 1.2)), stroke: (paint: rgb("#e03a2a"), thickness: 2pt, dash: (8pt, 6pt)))
  draw.line(P(xm(-0.5), ym(g(-0.5) - 1.2)), P(xm(5.5), ym(g(5.5) - 1.2)), stroke: (paint: rgb("#e03a2a"), thickness: 2pt, dash: (8pt, 6pt)))
  // 区域标注
  draw.content(P(370, 240), [f(x) + ε], anchor: "center", padding: 0pt)
  draw.content(P(370, 480), [f(x) − ε], anchor: "center", padding: 0pt)
})
