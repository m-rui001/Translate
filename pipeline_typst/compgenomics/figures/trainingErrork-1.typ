// k 近邻中训练误差随 k 的变化（红点 + 红色平滑曲线，base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 数据点（k, trainErr）近似原图
#let pts = (
  (1, 0.000), (2, 0.023), (3, 0.015), (4, 0.038), (5, 0.015), (6, 0.015),
  (7, 0.023), (8, 0.030), (9, 0.038), (10, 0.045), (11, 0.038), (12, 0.038),
)
#let x0 = 162
#let x1 = 878
#let y0 = 130
#let y1 = 756
#let px(v) = x0 + (v - 0.5) / 12.5 * (x1 - x0)
#let py(v) = y1 - (v + 0.004) / (0.046 + 0.004) * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.2pt + black)
  // 平滑曲线：手工控制点（Catmull 插值近似）
  let ctrl = (
    (1.0, 0.000), (2.0, 0.008), (3.0, 0.014), (4.0, 0.016), (5.0, 0.014), (6.0, 0.017),
    (7.0, 0.023), (8.0, 0.030), (9.0, 0.038), (10.0, 0.041), (11.0, 0.041), (12.0, 0.038),
  )
  for i in range(ctrl.len() - 1) {
    draw.line(P(px(ctrl.at(i).at(0)), py(ctrl.at(i).at(1))), P(px(ctrl.at(i + 1).at(0)), py(ctrl.at(i + 1).at(1))), stroke: 2.0pt + rgb("#e01010"))
  }
  for (k, v) in pts {
    draw.circle(P(px(k), py(v)), radius: 8.0 * u, fill: rgb("#e01010"), stroke: none)
  }
  for k in (2, 4, 6, 8, 10, 12) {
    draw.line(P(px(k), y1), P(px(k), y1 + 20), stroke: 2.2pt + black)
    draw.content(P(px(k), y1 + 60), text(size: 12.0pt)[#k], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 908), text(size: 13.5pt)[k], anchor: "center")
  for v in (0.00, 0.01, 0.02, 0.03, 0.04) {
    draw.line(P(x0, py(v)), P(x0 - 20, py(v)), stroke: 2.2pt + black)
    draw.content(P(x0 - 62, py(v)), text(size: 11.3pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(44, (y0 + y1) / 2), text(size: 13.5pt, rot(-90deg, reflow: true)[trainErr]), anchor: "center")
})
