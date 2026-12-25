// 图 9.6：不可分数据的软间隔支持向量机
#import "../fig_common.typ": *
#let W = 920
#let H = 813
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 105..905，y 5..700；x1∈[0,10]，x2∈[0,10]
  draw.line(P(105, 5), P(905, 5), P(905, 700), P(105, 700), close: true, stroke: (paint: black, thickness: 0.8pt))
  let xm(v) = 105 + v / 10 * 800
  let ym(v) = 700 - v / 10 * 695
  for t in (0, 2, 4, 6, 8, 10) {
    draw.line(P(xm(t), 700), P(xm(t), 714), stroke: 0.6pt)
    draw.content(P(xm(t), 744), text(font: sans-font, size: 11pt, str(t)), anchor: "center", padding: 0pt)
    draw.line(P(105, ym(t)), P(91, ym(t)), stroke: 0.6pt)
    draw.content(P(70, ym(t)), text(font: sans-font, size: 11pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
  }
  draw.content(P(505, 785), text(font: sans-font, size: 13pt, "x1"), anchor: "center", padding: 0pt)
  draw.content(P(36, 350), text(font: sans-font, size: 13pt, rotate(-90deg, reflow: true, "x2")), anchor: "center", padding: 0pt)
  // 决策边界 x2 = 5.2 - 0.5 x1 与间隔边界 ±0.7
  let f(v, b) = 5.2 - 0.5 * v + b
  draw.line(P(xm(0), ym(f(0, 0))), P(xm(10), ym(f(10, 0))), stroke: (paint: black, thickness: 2pt))
  draw.line(P(xm(0), ym(f(0, 0.75))), P(xm(10), ym(f(10, 0.75))), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 5pt)))
  draw.line(P(xm(0), ym(f(0, -0.75))), P(xm(10), ym(f(10, -0.75))), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 5pt)))
  // 蓝色圆点（大多数在边界上方）
  let blue = ((1.0, 6.4), (1.6, 5.5), (2.0, 7.6), (2.5, 6.0), (3.0, 4.7), (3.4, 6.7), (3.9, 5.2), (4.3, 7.3), (4.8, 6.0), (5.2, 4.4), (5.7, 6.8), (6.1, 5.1), (6.6, 7.5), (7.0, 4.2), (7.4, 6.5), (7.9, 5.3), (8.3, 7.0), (8.8, 4.6))
  let green = ((1.8, 2.4), (2.6, 1.7), (3.2, 3.2), (4.0, 2.8), (4.5, 1.4), (5.3, 2.3), (5.8, 3.6), (6.5, 2.0), (7.2, 3.1), (7.8, 1.5), (8.4, 2.7), (9.1, 1.8))
  for (a, b) in blue {
    draw.circle(P(xm(a), ym(b)), radius: 9 * u, fill: rgb("#7fa8dc"), stroke: rgb("#3f68a0"))
    // 错误分类/越界点：ζ > 0
    let d = b - f(a, 0)
    if d < 0.75 {
      draw.content(P(xm(a) + 16, ym(b) - 18), text(size: 12pt, "ζ_i"), anchor: "west", padding: 0pt)
    }
  }
  for (a, b) in green {
    draw.circle(P(xm(a), ym(b)), radius: 9 * u, fill: rgb("#7ac47a"), stroke: rgb("#3f8a3f"))
    let d = f(a, 0) - b
    if d < 0.75 {
      draw.content(P(xm(a) + 16, ym(b) + 18), text(size: 12pt, "ζ_i"), anchor: "west", padding: 0pt)
    }
  }
})
