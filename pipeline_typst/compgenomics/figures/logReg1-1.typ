// 逻辑回归（PDPN 表达预测亚型 0/1）：绿色 S 形概率曲线与观测点。原图 960×960。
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
  let x0 = 162
  let x1 = 880
  let y0 = 156
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [-2.5, 1.25]，y ∈ [-0.05, 1.05]
  let px(v) = x0 + (x1 - x0) * (v + 2.5) / 3.75
  let py(v) = y1 - (y1 - y0) * (v + 0.05) / 1.1
  // 绿色概率曲线：p = 1/(1+exp(6.5*(x-0.05)))
  let pts = range(121).map(j => {
    let x = -2.5 + j / 120 * 3.75
    let p = 1 / (1 + calc.exp(6.5 * (x - 0.05)))
    P(px(x), py(p))
  })
  draw.line(..pts, stroke: 2.2pt + rgb("#108010"))
  // 观测点：y=1 红色空心圆
  let red = rgb("#d02020")
  let xs1 = (-2.42, -2.12, -2.03, -2.0, -1.92, -1.82, -1.7, -1.65, -1.36, -1.25, -1.18, -1.1, -1.0, -0.98, -0.94, -0.9, -0.86, -0.82, -0.78, -0.74, -0.7, -0.66, -0.62, -0.58, -0.54, -0.5, -0.46, -0.42, -0.38, -0.34, -0.3, -0.26, -0.22, -0.18, -0.14, -0.1, -0.06, -0.02, 0.02, 0.06, 0.1, 0.14, 0.18, 0.22, 0.26, 0.3, 0.34, 0.36)
  for i in range(28) {
    let x = -1.2 + 1.55 * rnd(i, 1)
    draw.circle(P(px(x), py(1.0 + 0.012 * rnd(i, 2))), radius: 6.5 * u, fill: white, stroke: 1.8pt + red)
  }
  for x in xs1 {
    draw.circle(P(px(x), py(1.0)), radius: 6.5 * u, fill: white, stroke: 1.8pt + red)
  }
  // y=0 观测点
  for i in range(30) {
    let x = -0.5 + 1.65 * rnd(i, 3)
    draw.circle(P(px(x), py(0.0 + 0.01 * rnd(i, 4))), radius: 6.5 * u, fill: white, stroke: 1.8pt + red)
  }
  for x in (-0.48, -0.42, -0.36, -0.15, -0.02, 0.1, 0.25, 0.4, 0.5, 0.62, 0.75, 0.9, 1.02, 1.1) {
    draw.circle(P(px(x), py(0.0)), radius: 6.5 * u, fill: white, stroke: 1.8pt + red)
  }
  for v in (-2.0, -1.5, -1.0, -0.5, 0.0, 0.5, 1.0) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 6.4pt)[#v], anchor: "center")
  }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 44, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(52, 458), text(size: 6.4pt, rot(-90deg, reflow: true)[亚型（0 或 1）]), anchor: "center")
  draw.content(P(520, 910), text(size: 6.7pt)[PDPN 表达], anchor: "center")
})
