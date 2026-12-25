#import "../_vec_common.typ": *
// 结肠癌数据弹性网交叉验证：二项偏差随 -log(λ) 变化（红粗线 + 灰色误差棒）
#fig(640, 640, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 640), fill: white, stroke: none)
  draw.rect(P(170, 130), P(590, 500), fill: white, stroke: (paint: black, thickness: 1.2pt))
  // 红色粗曲线（先降后升）
  let rr = ()
  for k in range(40) {
    let q = k / 39
    let x = 170 + 420 * q
    let dev = 1.32 - 0.28 * calc.exp(-((q - 0.22) * (q - 0.22)) / 0.02) + 2.6 * calc.max(0, q - 0.28) * calc.max(0, q - 0.28) * 1.4
    rr.push(P(x, 500 - (dev - 1.0) * 120))
  }
  draw.line(..rr, stroke: (paint: rgb("#e01b1b"), thickness: 6pt, cap: "round"))
  // 灰色误差棒（在红线上方延伸）
  for k in range(0, 40, step: 2) {
    let q = k / 39
    let x = 170 + 420 * q
    let dev = 1.32 - 0.28 * calc.exp(-((q - 0.22) * (q - 0.22)) / 0.02) + 2.6 * calc.max(0, q - 0.28) * calc.max(0, q - 0.28) * 1.4
    let y0 = 500 - (dev - 1.0) * 120
    let up = (1.2 + 2.0 * q) * 118
    draw.line(P(x, y0), P(x, y0 - up), stroke: (paint: rgb("#999999"), thickness: 0.8pt))
    draw.line(P(x - 4, y0 - up), P(x + 4, y0 - up), stroke: (paint: rgb("#999999"), thickness: 0.8pt))
  }
  // 两条垂直虚线
  draw.line(P(275, 130), P(275, 500), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(298, 130), P(298, 500), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 轴与刻度
  for (x, s) in ((180, [2]), (280, [3]), (380, [4]), (490, [5]), (580, [6])) { t(P, x, 525, s, size: 10pt, anchor: "center") }
  for (y, s) in ((500, [1.0]), (380, [2.0]), (260, [3.0]), (140, [4.0])) { t(P, 160, y, s, size: 10pt, anchor: "end") }
  t(P, 380, 590, [$-log(lambda)$], size: 12pt, anchor: "center")
  t(P, 20, 300, [Binomial Deviance], size: 12pt, anchor: "center", rot: -90deg)
  // 顶部变量数轴
  let tops = ((230, [0]), (270, [11]), (300, [50]), (360, [132]), (420, [144]), (480, [157]), (550, [161]))
  draw.line(P(170, 118), P(590, 118), stroke: (paint: black, thickness: 1pt))
  for (x, s) in tops { t(P, x, 108, s, size: 9pt, anchor: "center") }
})
