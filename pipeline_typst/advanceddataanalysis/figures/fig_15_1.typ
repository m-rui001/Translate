// 图 15.1：观测点向第一主成分方向（蓝线 w）的投影示意图
#set page(width: 11cm, height: (11 * 736 / 812) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 812
#let H = 736
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 456.0 + x * 320.75
#let Y(y) = 319.0 - y * 287.5
// 观测点（空心圆）
#let obs = ((-0.48,0.29),(-0.45,0.29),(-0.42,0.28),(-0.37,0.27),(0.02,0.06),(0.05,0.07),(0.09,0.05),(0.04,0.01),(0.08,-0.01),(0.10,-0.02),(0.14,0.00),(0.17,0.05),(0.20,0.06),(0.22,0.02),(0.33,-0.20),(0.37,-0.52))
// 主成分方向上的投影点（蓝色实心点）
#let proj = ((-0.16,0.37),(-0.145,0.375),(-0.135,0.36),(0.015,0.045),(0.03,0.035),(0.04,-0.01),(0.065,-0.05),(0.075,-0.10),(0.22,-0.34),(0.31,-0.60))
// 投影连线（观测点 → 投影点，按原图配对近似）
#let pairs = ((0,-0.16,0.37),(1,-0.145,0.375),(2,-0.135,0.36),(4,0.015,0.045),(5,0.03,0.035),(6,0.04,-0.01),(7,0.065,-0.05),(8,0.075,-0.10),(9,0.04,-0.01),(10,0.07,-0.08),(11,0.08,-0.10),(12,0.09,-0.12),(13,0.10,-0.14),(14,0.22,-0.34),(15,0.31,-0.60))
// 主成分方向单位向量（斜率约 -2.37）
#let dir = (0.388, -0.922)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(110, 8), P(802, 629), stroke: 0.9pt + ink)
  xaxis(P, 629, ((135.5, [-1.0]), (296, [-0.5]), (456, [0.0]), (616, [0.5]), (777, [1.0])))
  yaxis(P, 110, ((31, [1.0]), (175, [0.5]), (319, [0.0]), (462, [-0.5]), (606, [-1.0])))
  draw.content(P(456, 700), text(size: 9pt)[x¹], anchor: "center")
  draw.content(P(35, 320), text(size: 9pt, rotate(-90deg, reflow: true)[x²]), anchor: "center")
  // 虚线延长（主成分轴的两端）
  draw.line(P(X(-0.35), Y(1.05)), P(X(-0.15), Y(0.38)), stroke: (paint: rgb("#1f4fd8"), thickness: 0.8pt, dash: "dashed"))
  draw.line(P(X(0.42), Y(-0.83)), P(X(0.47), Y(-1.05)), stroke: (paint: rgb("#1f4fd8"), thickness: 0.8pt, dash: "dashed"))
  // 观测点到投影的灰色连线
  for (k, px, py) in pairs {
    let op = obs.at(k)
    draw.line(P(X(op.at(0)), Y(op.at(1))), P(X(px), Y(py)), stroke: 0.45pt + luma(150))
  }
  // 观测点
  for (x, y) in obs {
    draw.circle(P(X(x), Y(y)), radius: 2.0pt, fill: white, stroke: 0.6pt + ink)
  }
  // 主成分方向蓝实线 + 箭头
  draw.line(P(X(-0.16), Y(0.37)), P(X(0.385), Y(-0.78)), stroke: 0.9pt + rgb("#1f4fd8"))
  let tip = (0.42, -0.86)
  draw.line(P(X(tip.at(0)), Y(tip.at(1))), P(X(0.36), Y(-0.76)), stroke: 0.9pt + rgb("#1f4fd8"))
  draw.line(P(X(tip.at(0)), Y(tip.at(1))), P(X(0.47), Y(-0.80)), stroke: 0.9pt + rgb("#1f4fd8"))
  draw.content(P(X(0.455), Y(-0.90)), text(size: 9pt, fill: ink)[w], anchor: "center")
  // 投影点（蓝色实心）
  for (x, y) in proj {
    draw.circle(P(X(x), Y(y)), radius: 2.0pt, fill: rgb("#1f4fd8"), stroke: none)
  }
})
