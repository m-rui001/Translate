// 图 17.4：经验 CDF 对理论 CDF（对角实线为理想拟合），空心圆显示轻微偏离
#set page(width: 11cm, height: (11 * 737 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 737
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(p) = 137.0 + p * 655.0
#let Y(c) = 608.0 - c * 582.0
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 9), P(800, 629), stroke: 0.9pt + ink)
  xaxis(P, 629, ((137, [0.0]), (268, [0.2]), (399, [0.4]), (530, [0.6]), (661, [0.8]), (792, [1.0])))
  yaxis(P, 107, ((608, [0.0]), (492, [0.2]), (375, [0.4]), (259, [0.6]), (142, [0.8]), (26, [1.0])))
  draw.content(P(453, 700), text(size: 9pt)[理论累积分布函数], anchor: "center")
  draw.content(P(36, 320), text(size: 9pt, rotate(-90deg, reflow: true)[经验累积分布函数]), anchor: "center")
  // 对角参考线
  draw.line(P(X(-0.04), Y(-0.04)), P(X(1.04), Y(1.04)), stroke: 0.7pt + ink)
  // 经验点（略高于对角线，偏离随 p 减小而增大）
  for i in range(0, 104) {
    let p = 0.032 + i * 0.0092
    let c = p + 0.05 * calc.pow(1 - p, 5.0) + 0.025 * calc.pow(1 - p, 2.0)
    draw.circle(P(X(p), Y(c)), radius: 2.3pt, fill: white, stroke: 0.55pt + ink)
  }
})
