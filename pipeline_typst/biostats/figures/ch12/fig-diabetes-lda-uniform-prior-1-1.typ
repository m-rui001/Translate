#import "../_vec_common.typ": *
// 糖尿病数据 LDA（均匀先验）分类区域与样本分组（sspg vs 葡萄糖）
#fig(800, 640, 11 / 800, P => {
  // 三块决策区域
  draw.rect(P(80, 60), P(520, 250), fill: rgb("#a8c8f8"), stroke: none)
  draw.rect(P(80, 250), P(330, 560), fill: rgb("#f8b0b0"), stroke: none)
  draw.rect(P(330, 250), P(520, 560), fill: rgb("#8fd8a0"), stroke: none)
  draw.rect(P(80, 430), P(520, 560), fill: rgb("#8fd8a0"), stroke: none)
  draw.rect(P(80, 430), P(330, 560), fill: rgb("#f8b0b0"), stroke: none)
  for x in (120, 200, 280, 360, 440, 500) { draw.line(P(x, 60), P(x, 560), stroke: (paint: white, thickness: 0.7pt)) }
  for y in (110, 200, 290, 380, 470, 540) { draw.line(P(80, y), P(520, y), stroke: (paint: white, thickness: 0.7pt)) }
  let normal = rgb("#ef7a72")
  let 化学 = rgb("#3aa05a")
  let overt = rgb("#6a8fe0")
  // normal 点（左下）
  for k in range(34) {
    let x = 115 + 140 * calc.abs(calc.sin(k * 0.71)) * calc.sin(k * 0.17)
    let y = 500 - 90 * calc.abs(calc.cos(k * 0.53))
    draw.circle(P(x, y), radius: 3pt, fill: normal, stroke: none)
  }
  // 化学 点（中下）
  for k in range(36) {
    let x = 230 + 110 * calc.abs(calc.sin(k * 0.83))
    let y = 480 - 130 * calc.abs(calc.cos(k * 0.61))
    draw.circle(P(x, y), radius: 3pt, fill: 化学, stroke: none)
  }
  // overt 点（右上）
  for k in range(36) {
    let x = 250 + 190 * calc.abs(calc.sin(k * 0.67))
    let y = 320 - 230 * calc.abs(calc.cos(k * 0.47))
    draw.circle(P(x, y), radius: 3pt, fill: overt, stroke: none)
  }
  // 置信椭圆与组中心十字
  draw.circle(P(190, 500), radius: 0.75cm, fill: none, stroke: (paint: normal, thickness: 1.2pt))
  draw.circle(P(330, 420), radius: 0.95cm, fill: none, stroke: (paint: 化学, thickness: 1.2pt))
  draw.circle(P(370, 250), radius: 1.0cm, fill: none, stroke: (paint: overt, thickness: 1.2pt))
  let cross(x, y) = {
    draw.line(P(x - 7, y), P(x + 7, y), stroke: (paint: black, thickness: 2pt))
    draw.line(P(x, y - 7), P(x, y + 7), stroke: (paint: black, thickness: 2pt))
  }
  cross(190, 500); cross(330, 420); cross(370, 250)
  t(P, 300, 600, [sspg], size: 10pt, anchor: "center")
  t(P, 30, 310, [葡萄糖], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((110, [100]), (200, [200]), (290, [300]), (380, [400]), (470, [500])) { t(P, x, 580, s, size: 8pt, anchor: "center") }
  for (y, s) in ((520, [400]), (430, [800]), (340, [1200]), (250, [1600])) { t(P, 70, y, s, size: 8pt, anchor: "end") }
  // 图例
  t(P, 590, 140, [组], size: 9pt)
  for (i, (c, s)) in ((normal, "normal"), (化学, "化学"), (overt, "overt")).enumerate() {
    draw.circle(P(596, 175 + i * 30), radius: 4pt, fill: c, stroke: none)
    draw.line(P(588, 175 + i * 30), P(604, 175 + i * 30), stroke: (paint: black, thickness: 1pt))
    t(P, 610, 180 + i * 30, s, size: 8pt)
  }
  t(P, 590, 320, [ghat_up], size: 9pt)
  for (i, (c, s)) in ((normal, "normal"), (化学, "化学"), (overt, "overt")).enumerate() {
    draw.rect(P(588, 350 + i * 30), P(610, 372 + i * 30), fill: c, stroke: none)
    t(P, 618, 366 + i * 30, s, size: 8pt)
  }
})
