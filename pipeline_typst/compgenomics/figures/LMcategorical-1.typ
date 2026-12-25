// 线性模型中的分类变量示意：exp 对 group（0/1 两组）的散点与拟合直线。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 88
  let x1 = 937
  let y0 = 18
  let y1 = 880
  // 灰色面板
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 数据坐标：x ∈ [-0.06, 1.06]，y ∈ [-3.3, 9.3]
  let px(v) = x0 + (x1 - x0) * (v + 0.06) / 1.12
  let py(v) = y1 - (y1 - y0) * (v + 3.3) / 12.6
  // 白色网格
  for v in (0, 0.4, 0.8) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.0pt + white)
  }
  for v in (-3, 0, 3, 6, 9) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.0pt + white)
  }
  // group=0 的观测值（y 由 -2.5 到 5.7 不等）
  let g0 = (-2.5, -1.7, -1.5, -1.4, -0.9, 0.4, 0.8, 1.1, 1.4, 1.8, 2.1, 2.3, 2.6, 2.9, 3.3, 3.8, 4.2, 4.4, 5.0, 5.1, 5.4, 5.7, 5.8)
  for (i, v) in g0.enumerate() {
    draw.circle(P(px(0) + 2 * calc.sin(i * 2.1), py(v)), radius: 4.5 * u, fill: black, stroke: none)
  }
  // group=1 的观测值（均值较高）
  let g1 = (1.9, 2.2, 2.5, 2.7, 3.0, 3.2, 3.4, 3.7, 4.0, 4.2, 4.4, 4.6, 4.8, 5.0, 5.3, 5.5, 5.8, 6.0, 8.6)
  for (i, v) in g1.enumerate() {
    draw.circle(P(px(1) + 2 * calc.sin(i * 2.1), py(v)), radius: 4.5 * u, fill: black, stroke: none)
  }
  // 线性拟合直线：y = 2.3 + 1.8 x
  draw.line(P(px(-0.055), py(2.3 - 1.8 * 0.055)), P(px(1.05), py(2.3 + 1.8 * 1.05)),
    stroke: 2.0pt + black)
  // 坐标轴刻度
  for v in (0, 0.4, 0.8) {
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 26), text(size: 13pt)[#v], anchor: "center")
  }
  for v in (-3, 0, 3, 6, 9) {
    draw.line(P(x0 - 8, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 15, py(v)), text(size: 13pt)[#v], anchor: "east")
  }
  draw.content(P(28, 450), text(size: 14pt, rot(-90deg, reflow: true)[表达量]), anchor: "center")
  draw.content(P(520, 938), text(size: 14pt)[分组], anchor: "center")
})
