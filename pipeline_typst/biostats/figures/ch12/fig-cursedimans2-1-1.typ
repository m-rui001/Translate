#import "../_vec_common.typ": *
// 维度灾难示意 2：单位超球体积占比 V(shell) 随维数 p 趋于 1
#fig(560, 400, 9.5 / 560, P => {
  gpanel(P, 75, 25, 545, 330, xg: (110, 215, 325, 435), yg: (35, 100, 170, 240, 310, 330))
  let pts = ()
  for k in range(41) {
    let p = k * 10
    let y = 320 - 275 * (1 - calc.exp(-p / 45))
    pts.push(P(85 + 450 * p / 400, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#2a5ad0"), thickness: 2pt))
  t(P, 300, 370, [p], size: 11pt, anchor: "center")
  t(P, 22, 180, [V(shell)], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((85, [0]), (200, [100]), (310, [200]), (425, [300]), (530, [400])) { t(P, x, 350, s, size: 9pt, anchor: "center") }
  for (y, s) in ((320, [0.00]), (250, [0.25]), (180, [0.50]), (110, [0.75]), (45, [1.00])) { t(P, 65, y, s, size: 9pt, anchor: "end") }
})
