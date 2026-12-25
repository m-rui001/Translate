#import "../_vec_common.typ": *
// 组织区域核密度（第二视图）：双热点（左大右小），蓝→黄
#fig(600, 560, 10 / 600, P => {
  draw.rect(P(0, 0), P(600, 560), fill: white, stroke: none)
  let cl(x) = int(calc.max(0, calc.min(255, calc.round(x))))
  let col(v) = {
    if v < 0.35 { rgb(cl(20 + 60 * v / 0.35), cl(20 + 40 * v / 0.35), cl(150 + 50 * v / 0.35)) }
    else if v < 0.7 { rgb(cl(80 + 175 * (v - 0.35) / 0.35), cl(60 + 70 * (v - 0.35) / 0.35), cl(200 - 140 * (v - 0.35) / 0.35)) }
    else { rgb(cl(255), cl(130 + 110 * (v - 0.7) / 0.3), cl(60 - 40 * (v - 0.7) / 0.3)) }
  }
  let cx = 230
  let cy = 320
  let inside(x, y) = {
    let dx = (x - cx) / 120
    let dy = (y - cy) / 165
    dx * dx + dy * dy < 1.0 and y < 520
  }
  for i in range(0, 250, step: 6) {
    for j in range(0, 330, step: 6) {
      let x = 105 + i
      let y = 240 + j
      if inside(x, y) {
        let d1 = calc.exp(-((x - 190) * (x - 190) + (y - 420) * (y - 420)) / 5200.0)
        let d2 = 0.58 * calc.exp(-((x - 310) * (x - 310) + (y - 330) * (y - 330)) / 2800.0)
        let v = calc.max(0, calc.min(1, (d1 + d2) * 1.02))
        draw.rect(P(x, y), P(x + 6, y + 6), fill: col(v), stroke: none)
      }
    }
  }
  t(P, 232, 232, [d], size: 18pt, anchor: "center")
  let bx = 450
  for k in range(40) {
    let v = 1 - k / 39
    draw.rect(P(bx, 60 + k * 10), P(bx + 20, 60 + (k + 1) * 10), fill: col(v), stroke: none)
  }
  draw.rect(P(bx, 60), P(bx + 20, 460), fill: none, stroke: (paint: black, thickness: 1pt))
  for (y, s) in ((90, [5e-04]), (200, [3e-04]), (330, [1e-04])) { t(P, bx + 30, y, s, size: 9pt) }
})
