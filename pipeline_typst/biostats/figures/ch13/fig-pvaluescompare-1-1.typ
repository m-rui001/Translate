#import "../_vec_common.typ": *
// 配对与非配对检验 p 值分布对比：TRUE（青，集中 0）与 FALSE（粉，较均匀）
#fig(480, 320, 9.5 / 480, P => {
  gpanel(P, 75, 20, 430, 260, xg: (110, 180, 250, 320, 390), yg: (35, 95, 155, 215, 250))
  let pink = rgb("#f0b0a8")
  let cyan = rgb("#a8e0dc")
  // FALSE（粉）：较宽、峰值在 0.6 附近
  for k in range(40) {
    let x = 95 + k * 6.6
    let d = 0.8 * calc.exp(-((k - 20) * (k - 20)) / 90.0) * 22
    draw.rect(P(x, 240), P(x + 6.6, 240 - d), fill: pink, stroke: none)
  }
  // TRUE（青）：在 0 附近高，长尾
  for k in range(40) {
    let x = 95 + k * 6.6
    let d = 150 * calc.exp(-k * 0.35) + 2
    draw.rect(P(x, 240), P(x + 6.6, 240 - d), fill: cyan, stroke: none)
  }
  t(P, 250, 300, [值], size: 10pt, anchor: "center")
  t(P, 22, 140, [计数], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((98, [0.00]), (180, [0.25]), (262, [0.50]), (345, [0.75]), (425, [1.00])) { t(P, x, 278, s, size: 8pt, anchor: "center") }
  for (y, s) in ((240, [0]), (135, [100]), (45, [200])) { t(P, 66, y, s, size: 8pt, anchor: "end") }
  t(P, 445, 80, [paired], size: 9pt)
  for (i, (c, s)) in ((pink, "FALSE"), (cyan, "TRUE")).enumerate() {
    draw.rect(P(440, 105 + i * 40), P(470, 140 + i * 40), fill: c, stroke: none)
    t(P, 476, 128 + i * 40, s, size: 7pt)
  }
})
