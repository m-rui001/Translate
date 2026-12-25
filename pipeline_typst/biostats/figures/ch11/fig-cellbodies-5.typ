#import "../_vec_common.typ": *
// Voronoi 分割边界（粉红）叠加核（蓝）与轮廓（黄）
#fig(362, 522, 7 / 362, P => {
  draw.rect(P(0, 0), P(362, 522), fill: rgb("#141a1a"), stroke: none)
  let cells = ((60, 45, 10), (115, 35, 10), (160, 60, 11), (55, 95, 10), (100, 85, 9), (150, 100, 12), (200, 75, 10),
    (45, 140, 10), (90, 135, 11), (140, 145, 13), (195, 130, 11), (245, 130, 10), (70, 185, 11), (115, 190, 12),
    (165, 195, 12), (215, 180, 10), (60, 230, 9), (100, 240, 10), (145, 240, 10), (190, 235, 10), (240, 225, 9),
    (290, 75, 11), (325, 115, 11), (300, 160, 11), (335, 205, 9), (300, 230, 10), (55, 330, 9), (95, 330, 10),
    (60, 375, 9), (115, 375, 9), (80, 420, 9), (130, 425, 9), (210, 420, 11), (240, 405, 10), (275, 430, 8), (190, 470, 8))
  // Voronoi 边界：用粉红多边形环近似（每个细胞一个较大的不规则轮廓）
  for (k, (x, y, r)) in cells.enumerate() {
    if calc.rem(k, 4) == 3 { continue }
    let R = r * 2.3
    let pts = ()
    for j in range(6) {
      let a = j * 1.047 + k * 0.3
      let rr = R * (0.85 + 0.2 * calc.sin(j * 2.1 + k))
      pts.push(P(x + rr * calc.cos(a), y + rr * calc.sin(a)))
    }
    draw.line(..pts, closed: true, fill: none, stroke: (paint: rgb("#d81a6a"), thickness: 1.3pt))
    draw.circle(P(x, y), radius: r * 0.72pt, fill: rgb("#1a1a8a"), stroke: none)
    draw.circle(P(x, y), radius: r * 0.95pt, fill: none, stroke: (paint: rgb("#d8c03a"), thickness: 1.1pt))
  }
})
