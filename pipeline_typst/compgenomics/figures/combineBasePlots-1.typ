// 组合基础图形：左为直方图，右为散点图（R base graphics 风格）。原图 960×672。
#set page(width: 12cm, height: 8.4cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 672), fill: white, stroke: none)
  // 左：直方图
  draw.content(P(260, 76), text(size: 6.7pt, weight: "bold")[你好，直方图！], anchor: "center")
  let hx0 = 150
  let hx1 = 360
  let hy0 = 186
  let hy1 = 500
  let hpx(v) = hx0 + (hx1 - hx0) * (v + 3) / 5.4
  let hpy(v) = hy1 - (hy1 - hy0) * v / 13
  // 柱数据：区间 [-3,-2]..[1,2]
  let bins = ((-2.8, 1), (-2.3, 0), (-1.8, 2), (-1.3, 3), (-0.8, 13), (-0.3, 7), (0.2, 10), (0.7, 6), (1.2, 6), (1.7, 2))
  for (v, c) in bins {
    draw.rect(P(hpx(v - 0.25), hpy(c)), P(hpx(v + 0.25), hpy(0)), fill: rgb("#ff2020"), stroke: 1.2pt + black)
  }
  draw.line(P(hx0, hy1), P(hx1, hy1), stroke: 1.2pt + black)
  draw.line(P(hx0, hy0), P(hx0, hy1), stroke: 1.2pt + black)
  for v in (-3, -1, 1, 2) {
    draw.line(P(hpx(v), hy1), P(hpx(v), hy1 + 8), stroke: 1.0pt + black)
    draw.content(P(hpx(v), hy1 + 28), text(size: 5.0pt)[#v], anchor: "center")
  }
  for v in (0, 2, 4, 6, 8, 12) {
    draw.line(P(hx0 - 8, hpy(v)), P(hx0, hpy(v)), stroke: 1.0pt + black)
    draw.content(P(hx0 - 22, hpy(v)), text(size: 5.0pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(30, 340), text(size: 5.7pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(260, 620), text(size: 5.7pt)[x], anchor: "center")
  // 右：散点图
  draw.content(P(730, 76), text(size: 6.7pt, weight: "bold")[散点图], anchor: "center")
  let sx0 = 560
  let sx1 = 880
  let sy0 = 160
  let sy1 = 510
  let spx(v) = sx0 + (sx1 - sx0) * (v + 3) / 5.0
  let spy(v) = sy1 - (sy1 - sy0) * (v + 2.2) / 4.6
  draw.rect(P(sx0, sy0), P(sx1, sy1), stroke: 1.2pt + black)
  // 确定性伪随机散点（大致均匀，x∈[-2.5,1.8], y∈[-2,2.2]）
  for i in range(52) {
    let x = -2.5 + 4.3 * rnd(i, 1)
    let y = -2.0 + 4.2 * rnd(i, 2)
    draw.circle(P(spx(x), spy(y)), radius: 5 * u, fill: white, stroke: 1.1pt + black)
  }
  for v in (-2, 0, 2) {
    draw.line(P(spx(v), sy1), P(spx(v), sy1 + 8), stroke: 1.0pt + black)
    draw.content(P(spx(v), sy1 + 28), text(size: 5.0pt)[#v], anchor: "center")
    draw.line(P(sx0 - 8, spy(v)), P(sx0, spy(v)), stroke: 1.0pt + black)
    draw.content(P(sx0 - 22, spy(v)), text(size: 5.0pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(734, 330), text(size: 5.7pt, rot(-90deg, reflow: true)[y 值]), anchor: "center")
  draw.content(P(720, 620), text(size: 5.7pt)[x 值], anchor: "center")
})
