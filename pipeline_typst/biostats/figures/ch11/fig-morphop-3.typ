#import "../_vec_common.typ": *
// 连通域标记结果：稀疏细胞核按标签着色
#fig(362, 522, 7 / 362, P => {
  draw.rect(P(0, 0), P(362, 522), fill: black, stroke: none)
  let cs = (rgb("#e0403a"), rgb("#3a8ad8"), rgb("#3ac05a"), rgb("#d8c03a"), rgb("#8a4ad0"), rgb("#e08a3a"), rgb("#3ad0c0"),
    rgb("#e05a9a"), rgb("#4a6ad8"), rgb("#7ac83a"), rgb("#c04a8a"), rgb("#3a9a9a"), rgb("#d8d05a"), rgb("#9a5a3a"))
  let cells = ((55, 95, 9), (90, 135, 10), (115, 190, 11), (70, 185, 10), (140, 145, 12), (60, 230, 8), (100, 240, 9),
    (145, 240, 9), (190, 235, 9), (165, 195, 11), (115, 35, 9), (150, 100, 11), (200, 75, 9), (240, 225, 8),
    (55, 330, 8), (95, 330, 9), (60, 375, 8), (80, 420, 8), (130, 425, 8), (210, 420, 10), (240, 405, 9),
    (290, 75, 10), (325, 115, 10), (300, 160, 10), (335, 205, 8), (300, 230, 9), (275, 430, 7), (190, 470, 7))
  for (k, (x, y, r)) in cells.enumerate() {
    let c = cs.at(calc.rem(k * 3 + 1, 14))
    draw.circle(P(x, y), radius: r * 1pt, fill: c, stroke: none)
    draw.circle(P(x + r * 0.35, y - r * 0.2), radius: r * 0.5pt, fill: black, stroke: none)
  }
})
