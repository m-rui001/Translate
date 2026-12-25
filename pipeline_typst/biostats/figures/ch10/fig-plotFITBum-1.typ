#import "../_vec_common.typ": *
// QQ 图：理论分位数 vs 观测分位数（红曲线与蓝对角线）
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 75, 25, 610, 560, xg: (100, 200, 320, 440, 550), yg: (45, 145, 245, 345, 445, 545))
  // 灰色参考线
  draw.line(P(100, 545), P(590, 70), stroke: (paint: rgb("#b0b0b0"), thickness: 1.6pt))
  // 蓝色对角线
  draw.line(P(100, 545), P(590, 70), stroke: (paint: rgb("#0000ff"), thickness: 2.4pt))
  // 红色观测曲线（略低于对角线）
  let pts = ()
  for k in range(40) {
    let q = k / 39
    let x = 100 + q * 490
    let y = 545 - q * 475 + 14 * calc.sin(q * 3.14159)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#ee0000"), thickness: 2.4pt))
  t(P, 340, 605, [Theoretical quantiles], size: 10pt, anchor: "center")
  t(P, 25, 290, [观测值 quantiles], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((110, [0.00]), (230, [0.25]), (350, [0.50]), (470, [0.75]), (590, [1.00])) { t(P, x, 580, s, size: 8pt, anchor: "center") }
  for (y, s) in ((545, [0.00]), (445, [0.25]), (345, [0.50]), (245, [0.75]), (145, [1.00])) { t(P, 66, y, s, size: 8pt, anchor: "end") }
})
