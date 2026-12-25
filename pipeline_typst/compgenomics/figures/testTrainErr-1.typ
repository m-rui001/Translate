// k 近邻中 k 与预测误差（1-accuracy）的关系：训练误差与测试误差（base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 数据点（k, training, test）取自原图
#let train = ((1, 0.000), (2, 0.023), (3, 0.015), (4, 0.038), (5, 0.015), (6, 0.015), (7, 0.023), (8, 0.030), (9, 0.038), (10, 0.045), (11, 0.038), (12, 0.038))
#let test = ((2, 0.074), (3, 0.074), (4, 0.038), (5, 0.038), (6, 0.055), (7, 0.055), (8, 0.055), (10, 0.074), (11, 0.055))
#let x0 = 160
#let x1 = 860
#let y0 = 60
#let y1 = 760
#let px(v) = x0 + (v - 0.5) / 12.0 * (x1 - x0)
#let py(v) = y1 - (v + 0.004) / (0.088 + 0.004) * (y1 - y0)

// 平滑曲线（Catmull-Rom 近似：用多项式拟合并采样）
#let smooth(pts, f) = range(120).map(i => {
  let x = 1 + 11 * i / 119
  (px(x), py(f(x)))
})

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.2pt + black)
  // 训练误差平滑曲线（先升后缓升，近似原图红色平滑线）
  let f-train(x) = 0.003 + 0.0038 * x
  // 用穿过原点的缓升直线段 + 轻微波动近似
  let train-curve = range(120).map(i => {
    let x = 1 + 11 * i / 119
    let base = 0.0035 + 0.0036 * x
    let bump = -0.002 * calc.exp(-calc.pow((x - 4) / 1.5, 2))
    (px(x), py(base + bump))
  })
  draw.line(..train-curve.map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + rgb("#d01010"))
  // 测试误差平滑曲线（先降后升，U 形）
  let test-curve = ()
  for i in range(120) {
    let x = 1 + 11 * i / 119
    let base = 0.048 + 0.0018 * calc.pow(x - 5.8, 2)
    if base <= 0.088 { test-curve.push((px(x), py(calc.max(0.045, base)))) }
  }
  draw.line(..test-curve.map(p => P(p.at(0), p.at(1))), stroke: 2.2pt + rgb("#20a020"))
  // 训练数据点（红圆）
  for (x, y) in train {
    draw.circle(P(px(x), py(y)), radius: 5.2 * u, fill: rgb("#d01010"), stroke: none)
  }
  // 测试数据点（绿圆）
  for (x, y) in test {
    draw.circle(P(px(x), py(y)), radius: 5.2 * u, fill: rgb("#20a020"), stroke: none)
  }
  // 坐标刻度
  for k in (2, 4, 6, 8, 10, 12) {
    draw.line(P(px(k), y1), P(px(k), y1 + 16), stroke: 2.0pt + black)
    draw.content(P(px(k), y1 + 54), text(size: 10.6pt)[#k], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 910), text(size: 12.0pt)[k], anchor: "center")
  for v in (0.00, 0.02, 0.04, 0.06, 0.08) {
    draw.line(P(x0, py(v)), P(x0 + 16, py(v)), stroke: 2.0pt + black)
    draw.content(P(x0 - 56, py(v)), text(size: 9.3pt)[#v], anchor: "east")
  }
  draw.content(P(34, (y0 + y1) / 2), text(size: 12.0pt, rot(-90deg, reflow: true)[预测误差（1−准确率）]), anchor: "center")
  // 图例（右下角）
  let lx = 640
  let ly = 690
  draw.rect(P(lx, ly - 14), P(lx + 32, ly + 18), fill: rgb("#d01010"), stroke: 2pt + black)
  draw.content(P(lx + 46, ly - 4), text(size: 10.6pt)[训练], anchor: "west")
  draw.rect(P(lx, ly + 30), P(lx + 32, ly + 62), fill: rgb("#20a020"), stroke: 2pt + black)
  draw.content(P(lx + 46, ly + 40), text(size: 10.6pt)[测试], anchor: "west")
})
