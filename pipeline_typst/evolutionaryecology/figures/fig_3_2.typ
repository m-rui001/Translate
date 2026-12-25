// 图 3.2：函数 f(x) 与 x₀、x₀+Δx 处的函数值及切线
#set page(width: 8.52cm, height: 6.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1028
#let H = 780
#let u = 8.52 / W
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 样条：把稀疏控制点插值为平滑折线，避免折角
#let sm(pts, n: 8) = {
  let out = ()
  let m = pts.len()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(m - 1))
  out
}
#let ink = luma(15)

// 满幅白色底板固定 bbox
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(179, 10), P(179, 659), stroke: 1.0pt + ink)
  draw.line(P(179, 659), P(1019, 659), stroke: 1.0pt + ink)

  // ---- 函数曲线 f(x)（按原图逐列取点，指数式陡增）----
  let curve = (
    (190, 656.5), (215, 656.0), (240, 654.5), (265, 651.0), (290, 646.0), (310, 641.5),
    (340, 632.5), (350, 629.5), (390, 614.0), (430, 596.0), (470, 574.5), (510, 550.0),
    (550, 521.0), (590, 491.0), (630, 456.5), (670, 419.5), (710, 379.0), (750, 335.5),
    (790, 289.0), (830, 239.0), (870, 185.5), (910, 129.5), (950, 69.5), (970, 38.5),
    (986, 15.5),
  )
  let pts = ()
  for (x, y) in sm(curve) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.15pt + ink)

  // ---- x₀ 处切线（虚线，自左下向右上）----
  draw.line(P(334, 658), P(985, 260), stroke: (paint: ink, thickness: 1.0pt, dash: (7pt, 4pt)))

  // ---- 两个函数值对应的水平/竖直点线 ----
  let dotline = (paint: ink, thickness: 0.7pt, dash: (0.9pt, 1.8pt))
  // f(x₀+Δx)：水平 y=521，竖直 x=560
  draw.line(P(179, 521), P(560, 521), stroke: dotline)
  draw.line(P(560, 521), P(560, 659), stroke: dotline)
  // f(x₀)：水平 y=564，竖直 x=495
  draw.line(P(179, 564), P(495, 564), stroke: dotline)
  draw.line(P(495, 564), P(495, 659), stroke: dotline)

  // ---- 曲线上的实心点 ----
  draw.circle(P(495, 564), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(560, 521), radius: 8 * u, fill: ink, stroke: none)

  // ---- 轴标与函数值标注 ----
  draw.content(P(166, 526), anchor: "east", text(size: 9.5pt, fill: ink)[$f(x_0 + Delta x)$])
  draw.content(P(166, 569), anchor: "east", text(size: 9.5pt, fill: ink)[$f(x_0)$])
  draw.content(P(488, 692), anchor: "center", text(size: 8.5pt, fill: ink)[$x_0$])
  draw.content(P(580, 692), anchor: "center", text(size: 8.5pt, fill: ink)[$x_0 + Delta x$])
  draw.content(P(600, 752), anchor: "center", text(size: 10.5pt, fill: ink)[$x$])
})
