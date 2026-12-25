#import "../_vec_common.typ": *
// 结肠癌变换数据交叉验证：二项偏差随 -log(λ) 变化
#fig(640, 640, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 640), fill: white, stroke: none)
  draw.rect(P(170, 130), P(590, 500), fill: white, stroke: (paint: black, thickness: 1.2pt))
  let rr = ()
  for k in range(40) {
    let q = k / 39
    let x = 170 + 420 * q
    let dev = 1.30 - 0.32 * calc.exp(-((q - 0.20) * (q - 0.20)) / 0.025) + 1.75 * calc.max(0, q - 0.26) * calc.max(0, q - 0.26) * 1.5
    rr.push(P(x, 500 - (dev - 1.0) * 120))
  }
  draw.line(..rr, stroke: (paint: rgb("#e01b1b"), thickness: 6pt, cap: "round"))
  for k in range(0, 40, step: 2) {
    let q = k / 39
    let x = 170 + 420 * q
    let dev = 1.30 - 0.32 * calc.exp(-((q - 0.20) * (q - 0.20)) / 0.025) + 1.75 * calc.max(0, q - 0.26) * calc.max(0, q - 0.26) * 1.5
    let y0 = 500 - (dev - 1.0) * 120
    let up = (1.1 + 1.4 * q) * 118
    draw.line(P(x, y0), P(x, y0 - up), stroke: (paint: rgb("#999999"), thickness: 0.8pt))
    draw.line(P(x - 4, y0 - up), P(x + 4, y0 - up), stroke: (paint: rgb("#999999"), thickness: 0.8pt))
  }
  draw.line(P(270, 130), P(270, 500), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(293, 130), P(293, 500), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  for (x, s) in ((180, [2]), (280, [3]), (380, [4]), (490, [5]), (580, [6])) { t(P, x, 525, s, size: 10pt, anchor: "center") }
  for (y, s) in ((500, [1.0]), (360, [1.5]), (230, [2.0]), (140, [2.5])) { t(P, 160, y, s, size: 10pt, anchor: "end") }
  t(P, 380, 590, [$-log(lambda)$], size: 12pt, anchor: "center")
  t(P, 20, 300, [Binomial Deviance], size: 12pt, anchor: "center", rot: -90deg)
  let tops = ((230, [0]), (270, [21]), (300, [59]), (360, [114]), (420, [126]), (480, [129]), (550, [127]))
  draw.line(P(170, 118), P(590, 118), stroke: (paint: black, thickness: 1pt))
  for (x, s) in tops { t(P, x, 108, s, size: 9pt, anchor: "center") }
})
