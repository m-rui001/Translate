#import "../_vec_common.typ": *
// 两种方法残差平方和之比的 log2 分布直方图（中心在 3，黄色竖线标出）
#fig(512, 320, 10 / 512, P => {
  gpanel(P, 70, 20, 500, 250, xg: (100, 160, 220, 280, 340, 400, 460), yg: (35, 95, 155, 215, 240))
  // 近似正态柱状分布
  for k in range(44) {
    let x = 55 + k * 8.5
    let dens = calc.exp(-((k - 22) * (k - 22)) / 70.0)
    let h = dens * 195 + (if calc.rem(k, 3) == 0 { 4 } else { 0 })
    draw.rect(P(x, 235), P(x + 8.5, 235 - h), fill: rgb("#555555").transparentize(15%), stroke: none)
  }
  // 黄色竖线
  draw.line(P(247, 35), P(247, 240), stroke: (paint: rgb("#e8b020"), thickness: 2.4pt))
  t(P, 275, 295, [log2 ratio of SSE, Method 1 vs 2], size: 10pt, anchor: "center")
  t(P, 25, 135, [计数], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((100, [0]), (175, [3]), (250, [6])) { t(P, x, 270, s, size: 9pt, anchor: "center") }
  for (y, s) in ((235, [0]), (155, [200]), (95, [400]), (35, [800])) { t(P, 60, y, s, size: 9pt, anchor: "end") }
})
