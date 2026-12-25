#import "../_vec_common.typ": *
// 约束排序第二层二维图：L2_PCo1 / L2_PCo2
#fig(800, 800, 11.5 / 800, P => {
  gpanel(P, 60, 40, 780, 740, xg: (170, 300, 440, 580, 710), yg: (180, 380, 580, 660))
  t(P, 420, 785, [L2_PCo1], size: 9pt, anchor: "center")
  t(P, 28, 450, [L2_PCo2], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((150, [-20]), (385, [0]), (620, [20])) {
    t(P, x, 760, s, size: 9pt, anchor: "center")
  }
  for (y, s) in ((180, [20]), (385, [0]), (585, [-20])) {
    t(P, 45, y, s, size: 9pt, anchor: "end")
  }
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#ff7f00"), rgb("#984ea3"))
  // 左上红色臂
  for k in range(240) {
    let a = 0.55 + 1.35 * k / 239
    let r = 1 + 0.12 * calc.sin(k * 1.7)
    let x = 380 - 265 * r * calc.cos(a - 0.9)
    let y = 360 - 125 * r * calc.sin(a) - 40 * calc.sin(k * 0.9)
    draw.circle(P(x, y), radius: 2.4pt, fill: cs.at(0), stroke: none)
  }
  // 右侧大弧
  for k in range(520) {
    let q = k / 519
    let a = -0.5 - 2.4 * q
    let r = 1 + 0.16 * calc.sin(k * 1.3)
    let x = 450 + 250 * r * calc.cos(a)
    let y = 360 + 290 * r * calc.sin(a)
    let c = if calc.rem(k, 4) == 0 { cs.at(1) } else if calc.rem(k, 4) == 1 { cs.at(2) } else if calc.rem(k, 4) == 2 { cs.at(4) } else { cs.at(3) }
    let cc = if y < 430 and q < 0.55 { cs.at(4) } else { c }
    draw.circle(P(x, y), radius: 2.3pt, fill: cc, stroke: none)
  }
  // 左下蓝色簇
  for k in range(220) {
    let x = 250 - 160 * calc.sin(k * 0.71) * calc.sin(k * 0.13)
    let y = 590 + 55 * calc.cos(k * 1.13) - 25 * calc.sin(k * 0.31)
    let c = if k < 150 { cs.at(1) } else if k < 190 { cs.at(2) } else { cs.at(4) }
    draw.circle(P(x, y), radius: 2.3pt, fill: c, stroke: none)
  }
  // 底部连接带
  for k in range(120) {
    let q = k / 119
    let x = 320 + 190 * q
    let y = 590 - 110 * q + 25 * calc.sin(k * 1.1)
    draw.circle(P(x, y), radius: 2.2pt, fill: cs.at(4), stroke: none)
  }
})
