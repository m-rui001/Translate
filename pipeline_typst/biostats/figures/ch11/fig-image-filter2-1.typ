#import "../_vec_common.typ": *
// 高斯滤波器权重曲线：w 对 seq_along(w)（钟形，峰值约 0.0032）
#fig(480, 400, 9 / 480, P => {
  gpanel(P, 90, 10, 465, 345, xg: (110, 180, 250, 320, 390, 440), yg: (30, 105, 180, 255, 330))
  let pts = ()
  for k in range(51) {
    let x = 90 + 345 * k / 50
    let y = 330 - 300 * calc.exp(-((k - 25.5) * (k - 25.5)) / 95.0)
    pts.push(P(x, y))
    draw.circle(P(x, y), radius: 4pt, fill: black, stroke: none)
  }
  t(P, 265, 385, [seq_along(w)], size: 10pt, anchor: "center")
  t(P, 25, 180, [w], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((100, [0]), (170, [10]), (240, [20]), (310, [30]), (380, [40]), (450, [50])) { t(P, x, 362, s, size: 8pt, anchor: "center") }
  for (y, s) in ((330, [0.000]), (255, [0.001]), (180, [0.002]), (105, [0.003])) { t(P, 80, y, s, size: 8pt, anchor: "end") }
})
