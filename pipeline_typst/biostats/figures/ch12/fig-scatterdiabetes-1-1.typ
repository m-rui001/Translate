#import "../_vec_common.typ": *
// 糖尿病数据散点：sspg vs 葡萄糖，按 group 着色（normal/化学/overt）
#fig(560, 480, 10 / 560, P => {
  gpanel(P, 75, 25, 470, 400, xg: (100, 190, 280, 370, 450), yg: (50, 140, 230, 320, 390))
  let normal = rgb("#ef7a72")
  let 化学 = rgb("#3aa05a")
  let overt = rgb("#6a8fe0")
  // normal：左下密集
  for k in range(90) {
    let x = 95 + 95 * calc.abs(calc.sin(k * 0.71)) * calc.sin(k * 0.17) + 40
    let y = 370 - 45 * calc.abs(calc.cos(k * 0.53)) - 10 * calc.sin(k * 0.31)
    draw.circle(P(calc.max(80, x), calc.min(390, y)), radius: 3.6pt, fill: normal, stroke: none)
  }
  // 化学：中下
  for k in range(55) {
    let x = 175 + 75 * calc.abs(calc.sin(k * 0.83)) + 10 * calc.sin(k * 0.3)
    let y = 340 - 70 * calc.abs(calc.cos(k * 0.61)) - 15 * calc.sin(k * 0.5)
    draw.circle(P(x, calc.max(190, calc.min(390, y))), radius: 3.6pt, fill: 化学, stroke: none)
  }
  // overt：右上
  for k in range(55) {
    let x = 250 + 150 * calc.abs(calc.sin(k * 0.67))
    let y = 290 - 210 * calc.abs(calc.cos(k * 0.47))
    draw.circle(P(calc.max(120, calc.min(460, x)), calc.max(45, y)), radius: 3.6pt, fill: overt, stroke: none)
  }
  t(P, 270, 445, [sspg], size: 11pt, anchor: "center")
  t(P, 25, 210, [葡萄糖], size: 11pt, anchor: "center", rot: -90deg)
  for (x, s) in ((115, [100]), (210, [200]), (305, [300]), (400, [400]), (490, [500])) { t(P, x, 420, s, size: 9pt, anchor: "center") }
  for (y, s) in ((370, [400]), (280, [800]), (190, [1200]), (95, [1600])) { t(P, 66, y, s, size: 9pt, anchor: "end") }
  t(P, 505, 130, [组别], size: 10pt)
  for (i, (c, s)) in ((normal, "正常"), (化学, "化学性"), (overt, "显性")).enumerate() {
    draw.circle(P(512, 170 + i * 32), radius: 4.5pt, fill: c, stroke: none)
    draw.line(P(504, 170 + i * 32), P(520, 170 + i * 32), stroke: (paint: black, thickness: 1pt))
    t(P, 528, 176 + i * 32, s, size: 8.5pt)
  }
})
