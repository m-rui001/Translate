#import "../_vec_common.typ": *
// 有效样本量：相关设计（红）与独立设计（青）的民意调查结果密度曲线
#fig(640, 400, 10 / 640, P => {
  gpanel(P, 60, 25, 520, 330, xg: (120, 200, 290, 380, 470), yg: (50, 130, 210, 290, 320))
  draw.line(P(295, 35), P(295, 320), stroke: (paint: rgb("#444444"), thickness: 1.2pt))
  // 独立设计（青色尖峰）
  let c1 = ()
  for k in range(61) {
    let q = k / 60
    let x = 70 + 445 * q
    let y = 320 - 290 * calc.exp(-((q - 0.5) * (q - 0.5)) / (2 * 0.07 * 0.07))
    c1.push(P(x, y))
  }
  draw.line(..c1, stroke: (paint: rgb("#1fc8c8"), thickness: 2pt))
  // 相关设计（红色宽矮）
  let c2 = ()
  for k in range(61) {
    let q = k / 60
    let x = 70 + 445 * q
    let y = 320 - 195 * calc.exp(-((q - 0.5) * (q - 0.5)) / (2 * 0.13 * 0.13))
    c2.push(P(x, y))
  }
  draw.line(..c2, stroke: (paint: rgb("#ef7a72"), thickness: 2pt))
  t(P, 290, 375, [Opinion poll result], size: 10pt, anchor: "center")
  t(P, 25, 180, [密度], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((120, [-1]), (295, [0]), (470, [1])) { t(P, x, 350, s, size: 9pt, anchor: "center") }
  for (y, s) in ((320, [0.0]), (210, [0.5]), (100, [1.0])) { t(P, 50, y, s, size: 9pt, anchor: "end") }
  // 图例
  t(P, 560, 100, [design], size: 10pt)
  for (i, (c, s)) in ((rgb("#ef7a72"), "correlated"), (rgb("#1fc8c8"), "independent")).enumerate() {
    draw.rect(P(550, 135 + i * 55), P(590, 180 + i * 55), fill: white, stroke: (paint: c, thickness: 1.8pt))
    t(P, 598, 162 + i * 55, s, size: 8pt)
  }
})
