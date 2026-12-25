// 组蛋白修饰得分与基因表达的线性模型：蓝色回归线与红色残差垂线。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 160
  let x1 = 880
  let y0 = 156
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x -5..232，y -8..158
  let px(v) = x0 + (x1 - x0) * (v + 5) / 237
  let py(v) = y1 - (y1 - y0) * (v + 8) / 166
  // 回归线 y = 22 + 0.48 x
  let line(v) = 22 + 0.48 * v
  // 成对观测点（同一 x 上两个 y，由红色竖线连接）
  for k in range(48) {
    let x = 16 + 1.72 * k * 2.0
    if x > 205 { x = 205 }
    let yl = line(x) - (7 + 26 * rnd(k, 1))
    let yu = line(x) + (5 + 26 * rnd(k, 2))
    draw.line(P(px(x), py(yl)), P(px(x), py(yu)), stroke: 1.4pt + rgb("#e01010"))
    draw.circle(P(px(x), py(yl)), radius: 4.6 * u, fill: black, stroke: none)
    draw.circle(P(px(x), py(yu)), radius: 4.6 * u, fill: black, stroke: none)
  }
  draw.line(P(px(-5), py(line(-5))), P(px(232), py(line(232))), stroke: 2.0pt + rgb("#2a2ae0"))
  for v in (0, 50, 100, 150, 200) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 42), text(size: 6.4pt)[#v], anchor: "center")
  }
  for v in (0, 50, 100, 150) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 44, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(48, 456), text(size: 6.7pt, rot(-90deg, reflow: true)[基因表达]), anchor: "center")
  draw.content(P(520, 900), text(size: 6.7pt)[组蛋白修饰评分], anchor: "center")
})
