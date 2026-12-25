#import "../_vec_common.typ": *
// p 值直方图与密度曲线：竖线 π0 与蓝色水平参考线
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 75, 25, 610, 560, xg: (95, 150, 215, 280, 345, 410, 475, 540, 600), yg: (45, 145, 245, 345, 445, 545))
  // 橙色直方图（在 0 附近高，长尾）
  let vals = (1.0, 0.44, 0.13, 0.087, 0.068, 0.06, 0.052, 0.045, 0.04, 0.036, 0.032, 0.03, 0.027, 0.024, 0.022, 0.02, 0.018, 0.017, 0.015, 0.014)
  for (i, v) in vals.enumerate() {
    let xa = 95 + i * 25
    draw.rect(P(xa, 545), P(xa + 24, 545 - v * 490), fill: rgb("#f5a623").transparentize(10%), stroke: none)
  }
  // 红色密度曲线（指数衰减）
  let pts = ()
  for k in range(60) {
    let q = k / 59
    let x = 95 + q * 500
    let y = 545 - 470 * calc.exp(-q * 14) - 8 * calc.exp(-q * 3)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#d62728"), thickness: 2.4pt))
  // pi0 竖线与蓝色水平线
  draw.line(P(180, 520), P(610, 520), stroke: (paint: rgb("#3f5fd0"), thickness: 1.4pt))
  draw.line(P(96, 150), P(96, 545), stroke: (paint: rgb("#3f5fd0"), thickness: 1.4pt))
  t(P, 105, 490, [π#sub[0]], size: 20pt, fill: black)
  t(P, 335, 600, [p-数值], size: 10pt, anchor: "center")
  t(P, 28, 290, [密度], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((100, [0.00]), (190, [0.25]), (360, [0.50]), (520, [0.75]), (600, [1.00])) { t(P, x, 580, s, size: 8pt, anchor: "center") }
  for (y, s) in ((545, [0.0]), (445, [2.5]), (345, [5.0]), (245, [7.5]), (145, [10.0])) { t(P, 66, y, s, size: 8pt, anchor: "end") }
})
