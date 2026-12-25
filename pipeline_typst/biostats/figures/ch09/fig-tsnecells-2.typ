#import "../_vec_common.typ": *
// t-SNE 单细胞嵌入（第二视图）：axis3 vs axis2
#fig(800, 640, 11 / 800, P => {
  gpanel(P, 95, 30, 755, 570, xg: (140, 280, 420, 560, 700), yg: (60, 175, 290, 405, 520, 550))
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#984ea3"), rgb("#ff7f00"))
  // 左下红色尾
  for k in range(240) {
    let q = k / 239
    let x = 230 + 70 * calc.cos(q * 3.3) + 50 * calc.sin(k * 0.37)
    let y = 250 + 280 * q + 18 * calc.sin(k * 1.7)
    draw.circle(P(x, y), radius: 2.8pt, fill: cs.at(0), stroke: none)
  }
  // 左上混合大团（绿/蓝/紫/橙）
  for k in range(420) {
    let x = 210 + 120 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 40 * calc.cos(k * 0.41)
    let y = 180 + 80 * calc.cos(k * 0.53) + 30 * calc.sin(k * 0.31)
    let c = if calc.rem(k, 4) == 0 { cs.at(1) } else if calc.rem(k, 4) == 1 { cs.at(2) } else if calc.rem(k, 4) == 2 { cs.at(3) } else { cs.at(4) }
    draw.circle(P(x, y), radius: 2.8pt, fill: c, stroke: none)
  }
  // 右上紫色团与右侧蓝色团
  for k in range(200) {
    let x = 410 + 90 * calc.sin(k * 0.83) * calc.sin(k * 0.19)
    let y = 110 + 45 * calc.cos(k * 0.61) - 10 * calc.sin(k * 1.3)
    draw.circle(P(x, y), radius: 2.8pt, fill: cs.at(3), stroke: none)
  }
  for k in range(180) {
    let x = 620 + 55 * calc.sin(k * 0.87) * calc.sin(k * 0.23)
    let y = 190 + 70 * calc.cos(k * 0.43) * calc.sin(k * 0.13)
    let c = if calc.rem(k, 4) == 0 { cs.at(2) } else if calc.rem(k, 4) == 1 { cs.at(3) } else { cs.at(1) }
    draw.circle(P(x, y), radius: 2.8pt, fill: c, stroke: none)
  }
  t(P, 420, 615, [axis3], size: 10pt, anchor: "center")
  t(P, 30, 300, [axis2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((140, [-20]), (280, [0]), (420, [20]), (560, [40])) { t(P, x, 590, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [20]), (175, [10]), (290, [0]), (405, [-10]), (520, [-20])) { t(P, 88, y, s, size: 8pt, anchor: "end") }
})
