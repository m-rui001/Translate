#import "../_vec_common.typ": *
// 鼠细胞数据弹性网交叉验证：误分类误差随 -log(λ) 变化（红点 + 灰色误差棒 + 竖直虚线）
#fig(640, 640, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 640), fill: white, stroke: none)
  draw.rect(P(160, 130), P(590, 500), fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(360, 130), P(360, 500), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 红点与误差棒（先快速下降后贴近 0）
  for k in range(34) {
    let q = k / 33
    let x = 170 + 410 * q
    let err = calc.max(0.0, 0.36 * calc.exp(-q * 6.5) - 0.004)
    let y = 500 - err * 1050
    let up = (0.05 + 0.09 * calc.exp(-q * 3)) * 1050
    draw.line(P(x, y), P(x, y - up), stroke: (paint: rgb("#888888"), thickness: 0.9pt))
    draw.line(P(x - 4, y - up), P(x + 4, y - up), stroke: (paint: rgb("#888888"), thickness: 0.9pt))
    draw.rect(P(x - 5, y - 5), P(x + 5, y + 5), fill: rgb("#e01b1b"), stroke: none)
  }
  for (x, s) in ((170, [1]), (270, [2]), (375, [3]), (490, [4]), (580, [5])) { t(P, x, 525, s, size: 10pt, anchor: "center") }
  for (y, s) in ((500, [0.0]), (410, [0.1]), (320, [0.2]), (230, [0.3])) { t(P, 150, y, s, size: 10pt, anchor: "end") }
  t(P, 380, 590, [$-log(lambda)$], size: 12pt, anchor: "center")
  t(P, 20, 300, [Misclassification Error], size: 12pt, anchor: "center", rot: -90deg)
  let tops = ((215, [0]), (250, [8]), (285, [10]), (320, [12]), (360, [13]), (400, [15]), (450, [16]), (500, [17]), (560, [18]))
  draw.line(P(160, 118), P(590, 118), stroke: (paint: black, thickness: 1pt))
  for (x, s) in tops { t(P, x, 108, s, size: 9pt, anchor: "center") }
})
