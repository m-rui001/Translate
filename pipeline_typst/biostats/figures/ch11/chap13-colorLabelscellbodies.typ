#import "../_vec_common.typ": *
// 细胞体分割标签图：黑色背景上彩色细胞体区域
#fig(340, 490, 6.5 / 340, P => {
  draw.rect(P(0, 0), P(340, 490), fill: black, stroke: none)
  let cs = (rgb("#2e8b3a"), rgb("#3aa0d8"), rgb("#e04a3a"), rgb("#d8a03a"), rgb("#8a4ad0"), rgb("#3ac8a0"), rgb("#e05a9a"))
  let cells = (
    (90, 70, 13), (150, 55, 10), (220, 75, 11), (280, 95, 9), (170, 120, 14), (250, 145, 12),
    (95, 160, 11), (60, 220, 10), (140, 200, 13), (210, 210, 10), (270, 230, 9), (110, 280, 12),
    (190, 290, 11), (250, 310, 10), (80, 350, 11), (150, 360, 13), (230, 380, 10), (290, 400, 8),
    (110, 430, 10), (190, 450, 12), (260, 460, 9), (50, 290, 9), (300, 170, 9), (305, 300, 8),
  )
  for (k, (x, y, r)) in cells.enumerate() {
    let c = cs.at(calc.rem(k, 7))
    // 略不规则的细胞体：叠两个错位圆
    draw.circle(P(x, y), radius: r * 1pt, fill: c, stroke: none)
    draw.circle(P(x + r * 0.4, y - r * 0.3), radius: r * 0.8pt, fill: c, stroke: none)
    draw.circle(P(x - r * 0.3, y + r * 0.4), radius: r * 0.7pt, fill: c, stroke: none)
  }
})
