// 基因表达与组蛋白修饰得分的线性回归散点图（base R graphics 风格）。原图 960×960。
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
  let x0 = 156
  let x1 = 878
  let y0 = 144
  let y1 = 768
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + black)
  // 数据坐标：x 10..100，y 0..210
  let px(v) = x0 + (x1 - x0) * (v - 8) / 95
  let py(v) = y1 - (y1 - y0) * v / 215
  // 散点：围绕直线 y = 2.05 x 分布
  for i in range(56) {
    let x = 14 + 82 * rnd(i, 1)
    let y = 2.02 * x + (rnd(i, 2) - 0.5) * 34
    if y < 0 { y = 2.0 }
    draw.circle(P(px(x), py(y)), radius: 5.2 * u, fill: black, stroke: none)
  }
  // 蓝色回归线
  draw.line(P(px(8), py(15)), P(px(102), py(210)), stroke: 2.0pt + rgb("#2a2ae0"))
  // 刻度
  for v in (20, 40, 60, 80, 100) {
    draw.line(P(px(v), y1), P(px(v), y1 + 12), stroke: 1.1pt + black)
    draw.content(P(px(v), y1 + 40), text(size: 5.7pt)[#v], anchor: "center")
  }
  for v in (0, 50, 100, 150, 200) {
    draw.line(P(x0 - 12, py(v)), P(x0, py(v)), stroke: 1.1pt + black)
    draw.content(P(x0 - 28, py(v)), text(size: 5.7pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(44, 456), text(size: 6.4pt, rot(-90deg, reflow: true)[基因表达]), anchor: "center")
  draw.content(P(520, 882), text(size: 6.4pt)[组蛋白修饰评分], anchor: "center")
})
