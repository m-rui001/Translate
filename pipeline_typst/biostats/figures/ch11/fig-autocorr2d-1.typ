#import "../_vec_common.typ": *
// 二维自相关热图（比例 r=10，DAPI 通道）：蓝→白→红，右侧色标
#fig(640, 720, 10 / 640, P => {
  let cl(x) = int(calc.max(0, calc.min(255, calc.round(x))))
  let col(v) = {
    if v < 0.5 { rgb(cl(30 + 380 * v), cl(60 + 300 * v), cl(150 + 180 * v)) }
    else { rgb(cl(210 + 80 * (v - 0.5) * 2), cl(110 + 30 * (v - 0.5) * 2), cl(90 - 30 * (v - 0.5) * 2)) }
  }
  // 热图主体（像素块模拟平滑热图）
  let x0 = 80
  let y0 = 60
  let n = 40
  let s = 11
  for i in range(n) {
    for j in range(n) {
      let v = 0.5 + 0.45 * calc.sin(i * 0.29) * calc.cos(j * 0.27) + 0.12 * calc.sin((i + j) * 0.5)
      v = calc.max(0, calc.min(1, v))
      draw.rect(P(x0 + j * s, y0 + i * s), P(x0 + (j + 1) * s, y0 + (i + 1) * s), fill: col(v), stroke: none)
    }
  }
  t(P, 300, 42, [r = 10, DAPI], size: 12pt, anchor: "center")
  // 色标
  let cx = 560
  for k in range(36) {
    let v = 1 - k / 35
    draw.rect(P(cx, 70 + k * 14), P(cx + 22, 70 + (k + 1) * 14), fill: col(v), stroke: none)
  }
  for (y, s) in ((70, [0.4]), (185, [0.3]), (290, [0.2]), (395, [0.1]), (500, [0.0])) { t(P, cx + 30, y + 5, s, size: 8pt) }
})
