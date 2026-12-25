#import "../_vec_common.typ": *
// Voronoi 瓦片图：灰色多边形网格与黑色细胞核
#fig(181, 261, 4.5 / 181, P => {
  draw.rect(P(0, 0), P(181, 261), fill: rgb("#f2f2f2"), stroke: none)
  let n = ((30, 30), (55, 22), (80, 35), (30, 55), (50, 50), (75, 58), (100, 45), (25, 78), (45, 75), (70, 82),
    (98, 74), (120, 74), (36, 105), (58, 108), (83, 112), (108, 102), (30, 128), (50, 135), (73, 136), (95, 132),
    (118, 128), (145, 44), (162, 60), (150, 86), (166, 106), (150, 120), (28, 180), (48, 180), (30, 205), (58, 205),
    (40, 230), (68, 232), (105, 225), (122, 218), (138, 228))
  // 用中点连线近似 Voronoi 边界
  for i in range(n.len()) {
    for j in range(i + 1, n.len()) {
      let a = n.at(i)
      let b = n.at(j)
      let d = calc.sqrt((a.at(0) - b.at(0)) * (a.at(0) - b.at(0)) + (a.at(1) - b.at(1)) * (a.at(1) - b.at(1)))
      if d < 36 {
        let mx = (a.at(0) + b.at(0)) / 2
        let my = (a.at(1) + b.at(1)) / 2
        let ux = (b.at(0) - a.at(0)) / d
        let uy = (b.at(1) - a.at(1)) / d
        let ln = d * 0.45
        draw.line(P(mx - uy * ln, my + ux * ln), P(mx + uy * ln, my - ux * ln),
          stroke: (paint: rgb("#b0b0b0"), thickness: 0.7pt))
      }
    }
  }
  // 黑色细胞核
  for (x, y) in n {
    draw.circle(P(x, y), radius: 5.5pt, fill: rgb("#303030"), stroke: none)
    draw.circle(P(x + 1, y), radius: 2.2pt, fill: rgb("#c03030"), stroke: none)
  }
})
