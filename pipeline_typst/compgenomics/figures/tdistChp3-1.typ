// t 分布与标准正态分布比较：v=1、v=3、v=10 与 N(0,1) 的密度曲线（base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 统计函数：标准正态与 t 分布密度（v=1,3,10）
#let gauss(x) = calc.exp(-x * x / 2) / calc.sqrt(2 * calc.pi)
#let t1(x) = 1 / (calc.pi * (1 + x * x))
#let t3(x) = 2 / (calc.pi * calc.sqrt(3) * calc.pow(1 + x * x / 3, 2))
#let t10(x) = 0.3891 * calc.pow(1 + x * x / 10, -5.5)
#let x0 = 158
#let x1 = 860
#let y0 = 60
#let y1 = 760
#let px(v) = x0 + (v + 4.2) / 8.4 * (x1 - x0)
#let py(v) = y1 - v / 0.42 * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.2pt + black)
  // 四条曲线（在 -4..4 上采样）
  let n = 260
  let xs = range(n).map(i => -4 + 8 * i / (n - 1))
  let curve(f, col) = {
    let pts = xs.map(x => (px(x), py(f(x))))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3.0pt + col)
  }
  curve(t10, rgb("#2020e0"))    // v=10 蓝
  curve(t3, rgb("#40d040"))     // v=3 绿
  curve(t1, rgb("#f0a020"))     // v=1 橙
  curve(gauss, rgb("#f02020"))  // 正态 红
  // 坐标刻度
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(px(v), y1 + 44), P(px(v), y1 + 62), stroke: 2.2pt + black)
    draw.content(P(px(v), y1 + 98), text(size: 10.6pt)[#v], anchor: "center")
  }
  for v in (0.0, 0.1, 0.2, 0.3, 0.4) {
    draw.line(P(x0 - 18, py(v)), P(x0, py(v)), stroke: 2.2pt + black)
    draw.content(P(x0 - 52, py(v)), text(size: 10.6pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 906), text(size: 12.0pt)[x], anchor: "center")
  draw.content(P(40, (y0 + y1) / 2), text(size: 12.0pt, rot(-90deg, reflow: true)[P(x)]), anchor: "center")
  // 图例（右上角，无边框）
  let lx = 610
  let ly = 140
  let leg = (
    ("N(μ=0, σ=1)", rgb("#f02020")),
    ("v=1", rgb("#f0a020")),
    ("v=3", rgb("#40d040")),
    ("v=10", rgb("#2020e0")),
  )
  for (i, (s, col)) in leg.enumerate() {
    let yy = ly + i * 54
    draw.line(P(lx, yy), P(lx + 66, yy), stroke: 4.5pt + col)
    draw.content(P(lx + 78, yy - 10), text(size: 9.9pt)[#s], anchor: "west")
  }
})
