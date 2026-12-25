#import "../_vec_common.typ": *
// 胞体分割叠加在暗红色图像上：蓝色核、黄/红轮廓、红色背景纹理
#fig(362, 522, 7 / 362, P => {
  draw.rect(P(0, 0), P(362, 522), fill: rgb("#141a1a"), stroke: none)
  // 暗红色背景纹理（大细胞团内部）
  for k in range(120) {
    let x = 60 + 150 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 30 * calc.cos(k * 0.37)
    let y = 110 + 130 * calc.cos(k * 0.53) * calc.sin(k * 0.17) + 20 * calc.sin(k * 0.31)
    draw.circle(P(x, y), radius: 8pt, fill: rgb("#4a1010").transparentize(65%), stroke: none)
  }
  let cells = ((60, 45, 10), (115, 35, 10), (160, 60, 11), (55, 95, 10), (100, 85, 9), (150, 100, 12), (200, 75, 10),
    (45, 140, 10), (90, 135, 11), (140, 145, 13), (195, 130, 11), (245, 130, 10), (70, 185, 11), (115, 190, 12),
    (165, 195, 12), (215, 180, 10), (60, 230, 9), (100, 240, 10), (145, 240, 10), (190, 235, 10), (240, 225, 9),
    (290, 75, 11), (325, 115, 11), (300, 160, 11), (335, 205, 9), (300, 230, 10), (55, 330, 9), (95, 330, 10),
    (60, 375, 9), (115, 375, 9), (80, 420, 9), (130, 425, 9), (210, 420, 11), (240, 405, 10), (275, 430, 8), (190, 470, 8))
  for (k, (x, y, r)) in cells.enumerate() {
    if calc.rem(k, 3) == 0 { continue }
    draw.circle(P(x, y), radius: r * 0.72pt, fill: rgb("#1a1a8a"), stroke: none)
    draw.circle(P(x, y), radius: r * 1pt, fill: none, stroke: (paint: rgb("#d8c03a"), thickness: 1.2pt))
    draw.circle(P(x + r * 0.3, y + r * 0.25), radius: r * 1.2pt, fill: none, stroke: (paint: rgb("#c02a2a"), thickness: 1pt))
  }
})
