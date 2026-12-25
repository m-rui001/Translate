#import "../_vec_common.typ": *
// 糖尿病 LDA 模型：sspg vs 葡萄糖 与三组决策区域（较平滑的边界）
#fig(640, 640, 10 / 640, P => {
  // 决策区域
  draw.rect(P(50, 50), P(470, 250), fill: rgb("#a8c8f8"), stroke: none)
  let green = ((50, 250), (470, 250), (470, 300), (250, 370), (50, 330))
  draw.line(..green.map(((x, y)) => P(x, y)), closed: true, fill: rgb("#8fd8a0"), stroke: none)
  let pink = ((50, 330), (250, 370), (470, 300), (470, 560), (50, 560))
  draw.line(..pink.map(((x, y)) => P(x, y)), closed: true, fill: rgb("#f8b0b0"), stroke: none)
  for x in (100, 180, 260, 340, 420) { draw.line(P(x, 50), P(x, 560), stroke: (paint: white, thickness: 0.7pt)) }
  for y in (100, 190, 280, 370, 460, 540) { draw.line(P(50, y), P(470, y), stroke: (paint: white, thickness: 0.7pt)) }
  let normal = rgb("#ef7a72")
  let 化学 = rgb("#3aa05a")
  let overt = rgb("#6a8fe0")
  for k in range(34) {
    let x = 95 + 130 * calc.abs(calc.sin(k * 0.71)) * calc.sin(k * 0.17)
    let y = 500 - 95 * calc.abs(calc.cos(k * 0.53))
    draw.circle(P(x, y), radius: 3pt, fill: normal, stroke: none)
  }
  for k in range(36) {
    let x = 210 + 120 * calc.abs(calc.sin(k * 0.83))
    let y = 470 - 130 * calc.abs(calc.cos(k * 0.61))
    draw.circle(P(x, y), radius: 3pt, fill: 化学, stroke: none)
  }
  for k in range(36) {
    let x = 260 + 160 * calc.abs(calc.sin(k * 0.67))
    let y = 330 - 220 * calc.abs(calc.cos(k * 0.47))
    draw.circle(P(x, y), radius: 3pt, fill: overt, stroke: none)
  }
  draw.circle(P(170, 500), radius: 0.72cm, fill: none, stroke: (paint: normal, thickness: 1.2pt))
  draw.circle(P(330, 420), radius: 0.95cm, fill: none, stroke: (paint: 化学, thickness: 1.2pt))
  draw.circle(P(370, 270), radius: 0.95cm, fill: none, stroke: (paint: overt, thickness: 1.2pt))
  let cross(x, y) = {
    draw.line(P(x - 7, y), P(x + 7, y), stroke: (paint: black, thickness: 2pt))
    draw.line(P(x, y - 7), P(x, y + 7), stroke: (paint: black, thickness: 2pt))
  }
  cross(170, 500); cross(330, 420); cross(370, 270)
  t(P, 260, 600, [sspg], size: 10pt, anchor: "center")
  t(P, 20, 305, [葡萄糖], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((85, [100]), (170, [200]), (255, [300]), (340, [400]), (425, [500])) { t(P, x, 580, s, size: 8pt, anchor: "center") }
  for (y, s) in ((530, [400]), (440, [800]), (350, [1200]), (260, [1600])) { t(P, 42, y, s, size: 8pt, anchor: "end") }
  t(P, 550, 140, [组], size: 9pt)
  for (i, (c, s)) in ((normal, "normal"), (化学, "化学"), (overt, "overt")).enumerate() {
    draw.circle(P(556, 175 + i * 30), radius: 4pt, fill: c, stroke: none)
    draw.line(P(548, 175 + i * 30), P(564, 175 + i * 30), stroke: (paint: black, thickness: 1pt))
    t(P, 570, 180 + i * 30, s, size: 8pt)
  }
  t(P, 550, 320, [ghat], size: 9pt)
  for (i, (c, s)) in ((normal, "normal"), (化学, "化学"), (overt, "overt")).enumerate() {
    draw.rect(P(548, 350 + i * 30), P(570, 372 + i * 30), fill: c, stroke: none)
    t(P, 578, 366 + i * 30, s, size: 8pt)
  }
})
