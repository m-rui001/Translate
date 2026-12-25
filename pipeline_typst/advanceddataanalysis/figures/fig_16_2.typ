// 图 16.2：三维散点（x¹, x², x³）及其在第一条主成分直线（红线）上的投影
#set page(width: 11cm, height: (11 * 677 / 903) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 903
#let H = 677
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 三维斜投影：x1 向右，x2 向右上（深度），x3 向上
#let proj(x1, x2, x3) = (400 + 259.4 * x1 + 291.7 * x2, 305 - 537.5 * x3 - 216.7 * x2)
#let Q(x1, x2, x3) = {
  let q = proj(x1, x2, x3)
  P(q.at(0), q.at(1))
}
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
// 观测点：x1 均匀散布，x3 集中在主成分线附近
#let pts3 = ()
#for i in range(0, 22) {
  let x1 = -0.42 + rnd(i + 1) * 1.15
  let x2 = -0.24 + rnd(i + 31) * 0.48
  let x3 = 0.15 - 0.02 * x1 + (rnd(i + 61) - 0.5) * 0.30 + 0.05 * x2
  pts3.push((x1, x2, x3))
}
// 红色主成分直线（屏幕两端点）
#let rl1 = (105.0, 283.0)
#let rl2 = (765.0, 310.0)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 立方体外框
  let corners = ((-0.8,-0.3,-0.4),(-0.8,-0.3,0.4),(-0.8,0.3,-0.4),(-0.8,0.3,0.4),(0.8,-0.3,-0.4),(0.8,-0.3,0.4),(0.8,0.3,-0.4),(0.8,0.3,0.4))
  let edges = ((0,1),(0,2),(1,3),(2,3),(4,5),(4,6),(5,7),(6,7),(0,4),(1,5),(2,6),(3,7))
  for (a, b) in edges {
    draw.line(Q(..corners.at(a)), Q(..corners.at(b)), stroke: 0.8pt + ink)
  }
  // 底面网格
  for k in range(-3, 4) {
    let x = k * 0.2
    draw.line(Q(calc.max(-0.8, x), -0.3, -0.4), Q(calc.max(-0.8, x), 0.3, -0.4), stroke: 0.5pt + luma(160))
  }
  for k in range(-1, 2) {
    let x = k * 0.2
    draw.line(Q(-0.8, x, -0.4), Q(0.8, x, -0.4), stroke: 0.5pt + luma(160))
  }
  // 刻度：x1（前下边）
  for (v, lab) in ((-0.8, [-0.8]), (-0.6, [-0.6]), (-0.4, [-0.4]), (-0.2, [-0.2]), (0.0, [0.0]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8])) {
    let q = proj(v, -0.3, -0.4)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0), q.at(1) + 7), stroke: 0.7pt + ink)
    draw.content(P(q.at(0), q.at(1) + 15), text(size: 6.8pt, fill: ink, lab), anchor: "north")
  }
  // 刻度：x2（右下边）
  for (v, lab) in ((-0.3, [-0.3]), (-0.2, [-0.2]), (-0.1, [-0.1]), (0.0, [0.0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3])) {
    let q = proj(0.8, v, -0.4)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) + 7, q.at(1) + 5), stroke: 0.7pt + ink)
    draw.content(P(q.at(0) + 12, q.at(1) + 3), text(size: 6.8pt, fill: ink, rotate(-36deg, reflow: true, lab)), anchor: "center")
  }
  // 刻度：x3（前左边）
  for (v, lab) in ((-0.4, [-0.4]), (-0.3, [-0.3]), (-0.2, [-0.2]), (-0.1, [-0.1]), (0.0, [0.0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4])) {
    let q = proj(-0.8, -0.3, v)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 7, q.at(1)), stroke: 0.7pt + ink)
    draw.content(P(q.at(0) - 12, q.at(1)), text(size: 6.8pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  // 轴标签
  draw.content(P(310, 640), text(size: 9pt)[x¹], anchor: "center")
  draw.content(P(800, 405), text(size: 9pt)[x²], anchor: "center")
  draw.content(P(42, 320), text(size: 9pt)[x³], anchor: "center")
  // 红色主成分直线
  draw.line(P(rl1.at(0), rl1.at(1)), P(rl2.at(0), rl2.at(1)), stroke: 0.9pt + red)
  // 观测点及其投影
  for (x1, x2, x3) in pts3 {
    let q = proj(x1, x2, x3)
    // 投影到红线的屏幕点（按 x 比例线性插值）
    let t = calc.max(0, calc.min(1, (q.at(0) - rl1.at(0)) / (rl2.at(0) - rl1.at(0))))
    let rx = rl1.at(0) + (rl2.at(0) - rl1.at(0)) * t
    let ry = rl1.at(1) + (rl2.at(1) - rl1.at(1)) * t
    draw.line(P(q.at(0), q.at(1)), P(rx, ry), stroke: 0.45pt + luma(150))
    draw.circle(P(q.at(0), q.at(1)), radius: 2.2pt, fill: ink, stroke: none)
    draw.circle(P(rx, ry), radius: 2.2pt, fill: red, stroke: none)
  }
})
