#import "../_vec_common.typ": *
// 弹性网系数路径图：系数随 -log(λ) 变化（多条彩色曲线）
#fig(576, 512, 9.5 / 576, P => {
  draw.rect(P(0, 0), P(576, 512), fill: white, stroke: none)
  draw.rect(P(130, 110), P(525, 390), fill: white, stroke: (paint: black, thickness: 1.2pt))
  let cols = (rgb("#e05a9a"), rgb("#e8a020"), rgb("#3aa05a"), rgb("#2a5ae0"), rgb("#d02a2a"), rgb("#8a8a3a"),
    rgb("#2aa0a0"), rgb("#8a4ad0"), rgb("#c85a2a"), rgb("#6a8a2a"), rgb("#e0c020"), rgb("#4a6a4a"))
  // 主曲线（粉色，快速上升）
  let main = ()
  for k in range(31) {
    let q = k / 30
    let x = 160 + 355 * q
    let y = 355 - 20 * q - 255 * calc.max(0, (q - 0.12) * 1.5) / (1 + calc.exp(-(q - 0.4) * 12)) - 70 * q
    main.push(P(x, calc.max(120, y)))
  }
  draw.line(..main, stroke: (paint: rgb("#e05a9a"), thickness: 2.2pt))
  // 其余系数曲线：在 λ 较大处从 0 附近分叉
  for (i, c) in cols.enumerate() {
    let pts = ()
    for k in range(31) {
      let q = k / 30
      let start = 0.30 + 0.02 * calc.rem(i, 5)
      let slope = (i - 5.5) * 14.0
      let x = 160 + 355 * q
      let y = 355 - calc.max(0, q - start) * slope - 6 * calc.sin(k * 0.9 + i)
      pts.push(P(x, calc.max(115, calc.min(385, y))))
    }
    draw.line(..pts, stroke: (paint: c, thickness: 1.8pt))
  }
  for (x, s) in ((165, [2]), (240, [3]), (320, [4]), (395, [5]), (475, [6])) { t(P, x, 415, s, size: 10pt, anchor: "center") }
  for (y, s) in ((355, [-1000]), (285, [0]), (220, [1000]), (150, [3000])) { t(P, 120, y, s, size: 9pt, anchor: "end", rot: -90deg) }
  t(P, 330, 470, [$-log(lambda)$], size: 11pt, anchor: "center")
  t(P, 18, 250, [Coefficients], size: 11pt, anchor: "center", rot: -90deg)
  let tops = ((160, [3]), (230, [83]), (310, [141]), (390, [157]), (480, [160]))
  draw.line(P(130, 100), P(525, 100), stroke: (paint: black, thickness: 1pt))
  for (x, s) in tops { t(P, x, 88, s, size: 9pt, anchor: "center") }
})
