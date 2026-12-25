#import "../_vec_common.typ": *
// Shepard 图：排序距离 vs 观测相异度（非度量/线性拟合）
#fig(640, 720, 10 / 640, P => {
  draw.rect(P(110, 60), P(600, 640), fill: white, stroke: (paint: black, thickness: 1pt))
  // 蓝色散点
  let n = 44
  let pts = ()
  for k in range(n) {
    let q = (k + 0.5) / n
    let x = 0.14 + 0.84 * q + 0.012 * calc.sin(k * 2.1)
    let y = 0.04 + 0.92 * (q * q * 0.55 + q * 0.45) + 0.012 * calc.cos(k * 1.7)
    pts.push((x, y))
    draw.circle(P(140 + x * 460, 620 - y * 540), radius: 2.6pt, fill: rgb("#0000ee"), stroke: none)
  }
  // 红色阶梯线
  let step = ()
  for (i, (x, y)) in pts.enumerate() {
    let px = 140 + x * 460
    let py = 620 - y * 540
    if i > 0 { step.push(P(px, py)) }
    step.push(P(px, py))
    step.push(P(px + 12, py))
  }
  draw.line(..step, stroke: (paint: rgb("#ee0000"), thickness: 1.2pt))
  t(P, 150, 105, text(size: 10pt)[Non-metric fit, R#super[2] = 0.999])
  t(P, 150, 130, text(size: 10pt)[Linear fit, R#super[2] = 0.997])
  t(P, 355, 700, [观测值 Dissimilarity], size: 10pt, anchor: "center")
  t(P, 45, 350, [Ordination Distance], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((180, [0.2]), (320, [0.4]), (455, [0.6]), (590, [0.8]), (725, [1.0])) {
    t(P, x, 665, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((620, [0.0]), (490, [0.2]), (360, [0.4]), (230, [0.6]), (100, [0.8]), (60, [1.0])) {
    t(P, 100, y, s, size: 8pt, anchor: "end")
  }
})
