#import "../_vec_common.typ": *
// 胚胎天数 LDA 分类区域（LD1 vs LD2）与散点
#fig(720, 560, 10.5 / 720, P => {
  // 三个决策区域（红/绿/蓝）
  draw.rect(P(80, 40), P(620, 480), fill: rgb("#f8b0b0"), stroke: none)
  // 绿色楔形区域（左上）
  let green = ((80, 40), (530, 40), (430, 190), (250, 360), (150, 480), (80, 480))
  draw.line(..green.map(((x, y)) => P(x, y)), closed: true, fill: rgb("#8fd8a0"), stroke: none)
  // 蓝色区域（左下）
  let blue = ((80, 480), (150, 480), (250, 360), (330, 480))
  draw.line(..blue.map(((x, y)) => P(x, y)), closed: true, fill: rgb("#a8c8f8"), stroke: none)
  // 网格
  for x in (130, 210, 300, 390, 480, 560) { draw.line(P(x, 40), P(x, 480), stroke: (paint: white, thickness: 0.7pt)) }
  for y in (70, 150, 230, 310, 390, 460) { draw.line(P(80, y), P(620, y), stroke: (paint: white, thickness: 0.7pt)) }
  // 散点
  let cs = (rgb("#d05a5a"), rgb("#2a8a3a"), rgb("#2a5ad0"))
  let groups = ((rgb("#d05a5a"), (430, 150, 90, 80), 36), (rgb("#2a8a3a"), (330, 180, 100, 80), 30), (rgb("#2a5ad0"), (190, 330, 80, 70), 14))
  for (c, (cx, cy, rx, ry), n) in groups {
    for k in range(n) {
      let a = k * 2.39996
      let r = calc.sqrt((k + 0.5) / n)
      let x = cx + rx * r * calc.cos(a) + 8 * calc.sin(k * 1.3)
      let y = cy + ry * r * calc.sin(a) + 8 * calc.cos(k * 1.7)
      draw.circle(P(calc.max(85, calc.min(615, x)), calc.max(45, calc.min(475, y))), radius: 3.4pt, fill: c, stroke: none)
    }
  }
  t(P, 350, 520, [LD1], size: 10pt, anchor: "center")
  t(P, 25, 255, [LD2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((150, [-2.5]), (300, [0.0]), (450, [2.5])) { t(P, x, 500, s, size: 8pt, anchor: "center") }
  for (y, s) in ((60, [2]), (160, [1]), (260, [0]), (360, [-1]), (460, [-2]), (480, [-3])) { t(P, 70, y, s, size: 8pt, anchor: "end") }
  // 图例
  t(P, 650, 100, [edhat], size: 8pt)
  for (i, (c, s)) in ((rgb("#f8b0b0"), "E3.25"), (rgb("#8fd8a0"), "E3.5"), (rgb("#a8c8f8"), "E4.5")).enumerate() {
    draw.rect(P(650, 125 + i * 34), P(672, 152 + i * 34), fill: c, stroke: none)
    t(P, 680, 146 + i * 34, s, size: 7pt)
  }
  t(P, 650, 280, [ed], size: 8pt)
  for (i, (c, s)) in ((rgb("#d05a5a"), "E3.25"), (rgb("#2a8a3a"), "E3.5"), (rgb("#2a5ad0"), "E4.5")).enumerate() {
    draw.circle(P(656, 310 + i * 28), radius: 3.4pt, fill: c, stroke: none)
    t(P, 668, 315 + i * 28, s, size: 7pt)
  }
})
