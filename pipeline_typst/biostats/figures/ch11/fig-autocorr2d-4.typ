#import "../_vec_common.typ": *
// 二维自相关热图（全部通道，半径 r 到 100）
#fig(640, 720, 10 / 640, P => {
  let cl(x) = int(calc.max(0, calc.min(255, calc.round(x))))
  let col(v) = {
    if v < 0.25 { rgb(cl(20 + 480 * v), cl(40 + 720 * v), cl(160 + 320 * v)) }
    else if v < 0.6 { rgb(cl(140 + 180 * (v - 0.25) / 0.35), cl(220 + 30 * (v - 0.25) / 0.35), cl(240 - 150 * (v - 0.25) / 0.35)) }
    else { rgb(cl(240 - 40 * (v - 0.6) / 0.4), cl(230 - 180 * (v - 0.6) / 0.4), cl(70 - 50 * (v - 0.6) / 0.4)) }
  }
  let x0 = 80
  let y0 = 60
  let n = 40
  let s = 11
  for i in range(n) {
    for j in range(n) {
      let v = 0.48 + 0.42 * calc.sin(i * 0.31 + 1.2) * calc.cos(j * 0.29 - 0.5) + 0.14 * calc.cos((i + j) * 0.4)
      v = calc.max(0, calc.min(1, v))
      draw.rect(P(x0 + j * s, y0 + i * s), P(x0 + (j + 1) * s, y0 + (i + 1) * s), fill: col(v), stroke: none)
    }
  }
  t(P, 300, 42, [r = 100, all channels], size: 12pt, anchor: "center")
  let cx = 560
  for k in range(36) {
    let v = 1 - k / 35
    draw.rect(P(cx, 70 + k * 14), P(cx + 22, 70 + (k + 1) * 14), fill: col(v), stroke: none)
  }
  for (y, s) in ((70, [1.0]), (190, [0.5]), (310, [0.0]), (430, [-0.2])) { t(P, cx + 30, y + 5, s, size: 8pt) }
})
