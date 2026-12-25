#import "../_vec_common.typ": *
// 维度灾难示意 1：单位超立方体内接超球半径 sideLength 随维数 p 衰减
#fig(560, 400, 9.5 / 560, P => {
  gpanel(P, 75, 25, 545, 330, xg: (110, 215, 325, 435), yg: (35, 100, 170, 240, 310, 330))
  let pts = ()
  for k in range(41) {
    let p = k * 10
    let r = calc.sqrt(p * 3.14159) / calc.sqrt(2 * 3.14159 * calc.exp(1)) * 1.0
    let y = 320 - 275 * calc.min(1.0, calc.max(0.0, 1.0 / calc.sqrt(p * 1.0 + 1.0) * 1.6))
    pts.push(P(85 + 450 * p / 400, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#e01b1b"), thickness: 2pt))
  // 黑色虚线参考线 y=1
  draw.line(P(75, 45), P(545, 45), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  t(P, 300, 370, [p], size: 11pt, anchor: "center")
  t(P, 22, 180, [sideLength], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((85, [0]), (200, [100]), (310, [200]), (425, [300]), (530, [400])) { t(P, x, 350, s, size: 9pt, anchor: "center") }
  for (y, s) in ((320, [0.00]), (250, [0.25]), (180, [0.50]), (110, [0.75]), (45, [1.00])) { t(P, 65, y, s, size: 9pt, anchor: "end") }
})
