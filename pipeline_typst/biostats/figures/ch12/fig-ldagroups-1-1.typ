#import "../_vec_common.typ": *
// 五个体征（rw, fbg, 葡萄糖, insulin, sspg）按三组（normal/化学/overt）的密度分布
#fig(560, 1200, 9.5 / 560, P => {
  let vars = ("rw", "fbg", "葡萄糖", "insulin", "sspg")
  let xr = ((0.7, 1.2), (30, 320), (250, 1650), (30, 750), (50, 480))
  let ticks = (("0.7", "0.8", "0.9", "1.0", "1.1", "1.2"), ("100", "200", "300"), ("400", "800", "1200", "1600"), ("200", "400", "600"), ("100", "200", "300", "400", "500"))
  let colors = (rgb("#e05a5a"), rgb("#2a9a4a"), rgb("#5a8fd0"))
  let peaks = ((0.85, 1.05, 1.12), (60, 110, 70), (350, 420, 500), (50, 90, 220), (110, 190, 290))
  let amps = ((0.028, 0.032, 0.035), (0.028, 0.042, 0.012), (0.009, 0.006, 0.0015), (0.006, 0.004, 0.006), (0.006, 0.007, 0.0045))
  let ymax = (0.036, 0.045, 0.011, 0.0075, 0.0085)
  let yticks = (("0.01", "0.02", "0.03"), ("0.01", "0.02", "0.03", "0.04"), ("0.0025", "0.0050", "0.0075", "0.0100"), ("0.002", "0.004", "0.006"), ("0.002", "0.004", "0.006"))
  for (i, v) in vars.enumerate() {
    let y0 = 30 + i * 225
    gpanel(P, 70, y0, 530, y0 + 150, xg: (130, 220, 310, 400, 490), yg: (y0 + 35, y0 + 100))
    t(P, 300, y0 - 10, [v], size: 8pt, anchor: "center")
    // 三条密度曲线
    for g in range(3) {
      let pts = ()
      for k in range(51) {
        let q = k / 50
        let x = 75 + 450 * q
        let mu = (peaks.at(i).at(g) - xr.at(i).at(0)) / (xr.at(i).at(1) - xr.at(i).at(0))
        let sd = 0.055 + 0.03 * g
        let dens = amps.at(i).at(g) * calc.exp(-((q - mu) * (q - mu)) / (2 * sd * sd))
        let y = y0 + 150 - dens / ymax.at(i) * 145
        pts.push(P(x, calc.max(y0 + 5, y)))
      }
      draw.line(..pts, stroke: (paint: colors.at(g), thickness: 1.5pt))
    }
    // 刻度
    for (k, s) in ticks.at(i).enumerate() {
      let x = 75 + 450 * (k + 0.5) / ticks.at(i).len()
      t(P, x, y0 + 170, s, size: 5.5pt, anchor: "center")
    }
    for (k, s) in yticks.at(i).enumerate() {
      t(P, 62, y0 + 140 - k * 40, s, size: 5.2pt, anchor: "end", rot: -90deg)
    }
    if i == 2 { t(P, 30, y0 + 90, [密度], size: 8pt, anchor: "center", rot: -90deg) }
  }
  t(P, 300, 1160, [值], size: 9pt, anchor: "center")
  // 图例
  t(P, 150, 1178, [组], size: 8pt)
  for (i, (c, s)) in ((colors.at(0), "normal"), (colors.at(1), "化学"), (colors.at(2), "overt")).enumerate() {
    draw.rect(P(190 + i * 100, 1168), P(214 + i * 100, 1190), fill: white, stroke: (paint: c, thickness: 1.4pt))
    t(P, 220 + i * 100, 1184, s, size: 7pt)
  }
})
