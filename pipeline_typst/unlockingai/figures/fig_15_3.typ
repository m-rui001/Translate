// =====================================================================
// 图 15.3  观测备件需求（蓝色虚线）与累计需求（橙色实线，Logistic 曲线）
// 原图：fig_15_3.png（830×425 px）。右上参数框：A = 240, k = 0.3, T = 12。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 830
#let H = 425
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let blue = rgb("#2f78c8")
#let orange = rgb("#f08a1a")
#let beige = rgb("#f2d5a8")

#let interp(x, pts) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i); let b = pts.at(i + 1)
    if x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  pts.at(pts.len() - 1).at(1)
}

#canvas({
  draw.rect(P(0, 0), P(830, 425), fill: white, stroke: none)
  let x0 = 100; let pw = 690; let y0 = 44; let ph = 280
  let X(x) = x0 + x / 36 * pw
  let Y(v) = y0 + ph - v / 255 * ph
  // 网格
  for k in range(1, 5) { draw.line(P(x0, Y(k * 50)), P(x0 + pw, Y(k * 50)), stroke: 0.5pt + luma(228)) }
  for x in (0, 10, 20, 30) {
    draw.line(P(X(x), y0), P(X(x), y0 + ph), stroke: 0.5pt + luma(228))
    draw.content(P(X(x), y0 + ph + 16), text(size: 10pt)[#x], anchor: "center")
  }
  for k in range(6) {
    draw.content(P(x0 - 10, Y(k * 50)), text(size: 10pt)[#(k * 50)], anchor: "east")
  }
  // 累计需求（Logistic）
  let cum(x) = 240 / (1 + calc.exp(-0.3 * (x - 12)))
  let pts = ()
  for i in range(0, 181) {
    let x = i / 180 * 36
    pts.push(P(X(x), Y(cum(x))))
  }
  // 中段浅米色高亮（原图曲线中部泛白）
  draw.line(..pts, stroke: 5pt + beige)
  draw.line(..pts, stroke: 2.2pt + orange)
  // 观测需求（蓝色虚线）
  let obs = ((0, 0), (6, 0), (8, 4), (10, 20), (12, 27), (14, 27), (16, 24), (18, 20), (20, 16), (22, 13), (24, 10), (27, 7), (30, 4), (33, 2), (36, 1))
  let p2 = ()
  for i in range(0, 121) {
    let x = i / 120 * 36
    p2.push(P(X(x), Y(interp(x, obs))))
  }
  draw.line(..p2, stroke: (paint: blue, thickness: 2.2pt, dash: (7pt, 5pt)))
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y0 + ph), stroke: 1pt + black)
  draw.line(P(x0, y0 + ph), P(x0 + pw, y0 + ph), stroke: 1pt + black)
  draw.content(P(x0 + pw / 2, y0 + ph + 42), text(size: 13pt)[年份], anchor: "center")
  draw.content(P(38, y0 + ph / 2), text(size: 13pt, rotate(-90deg)[需求]), anchor: "center")
  // 图例与标题
  draw.content(P(x0 + 16, y0 + 26), text(size: 15pt)[需求曲线], anchor: "west")
  draw.line(P(x0 + 18, y0 + 60), P(x0 + 56, y0 + 60), stroke: 2.2pt + blue)
  draw.content(P(x0 + 64, y0 + 60), text(size: 11pt)[观测备件需求], anchor: "west")
  draw.line(P(x0 + 18, y0 + 92), P(x0 + 56, y0 + 92), stroke: 2.2pt + orange)
  draw.content(P(x0 + 64, y0 + 92), text(size: 11pt)[累计需求], anchor: "west")
  // 参数框
  draw.rect(P(684, 62), P(786, 150), fill: white, stroke: 1.6pt + black, radius: 4pt)
  draw.content(P(700, 84), text(size: 12pt)[A = 240], anchor: "west")
  draw.content(P(700, 108), text(size: 12pt)[k = 0.3], anchor: "west")
  draw.content(P(700, 132), text(size: 12pt)[T = 12], anchor: "west")
})
