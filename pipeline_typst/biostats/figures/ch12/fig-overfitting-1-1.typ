#import "../_vec_common.typ": *
// 过拟合示意：黑色散点、橙色线性趋势线、蓝色高次插值曲线
#fig(480, 480, 9.5 / 480, P => {
  gpanel(P, 70, 25, 465, 410, xg: (100, 190, 280, 370, 450), yg: (55, 130, 205, 280, 355, 400))
  // 橙色真实趋势线
  draw.line(P(85, 390), P(450, 55), stroke: (paint: rgb("#e8862c"), thickness: 2.6pt))
  // 蓝色过拟合曲线（在点间上下振荡）
  let pts = ()
  for k in range(61) {
    let q = k / 60
    let x = 85 + 365 * q
    let y = 390 - 330 * q - 38 * calc.sin(q * 34) * (0.5 + 0.5 * q)
    pts.push(P(x, calc.max(35, calc.min(405, y))))
  }
  draw.line(..pts, stroke: (paint: rgb("#1a3ae0"), thickness: 2.4pt))
  // 黑色散点
  for k in range(22) {
    let q = k / 21
    let x = 85 + 365 * q + 5 * calc.sin(k * 1.7)
    let y = 390 - 330 * q + 16 * calc.sin(k * 2.3) + 8
    draw.circle(P(x, y), radius: 5pt, fill: black, stroke: none)
  }
  t(P, 270, 435, [x], size: 11pt, anchor: "center")
  t(P, 22, 215, [y], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((95, [0]), (190, [10]), (280, [20]), (370, [30])) { t(P, x, 412, s, size: 9pt, anchor: "center") }
  for (y, s) in ((390, [0]), (320, [5]), (250, [10]), (180, [15])) { t(P, 62, y, s, size: 9pt, anchor: "end") }
})
