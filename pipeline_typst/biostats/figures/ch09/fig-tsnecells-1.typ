#import "../_vec_common.typ": *
// t-SNE 单细胞嵌入（第一视图）：axis1 vs axis2，颜色代表细胞群
#fig(800, 640, 11 / 800, P => {
  gpanel(P, 100, 35, 760, 570, xg: (170, 300, 430, 560, 690), yg: (60, 180, 300, 420, 540))
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#984ea3"), rgb("#ff7f00"))
  // 左侧大团（紫/橙/绿/蓝混合）
  for k in range(420) {
    let q = k / 419
    let x = 260 + 95 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 35 * calc.cos(q * 9)
    let y = 170 + 145 * calc.sin(q * 2.2) + 45 * calc.cos(k * 0.57)
    let c = if q < 0.3 { cs.at(3) } else if q < 0.5 { cs.at(4) } else if q < 0.8 { cs.at(2) } else { cs.at(1) }
    draw.circle(P(x, y), radius: 2.8pt, fill: c, stroke: none)
  }
  // 底部蓝色/绿色团
  for k in range(150) {
    let x = 445 + 45 * calc.sin(k * 0.83) * calc.sin(k * 0.21)
    let y = 445 + 75 * calc.cos(k * 0.61) * calc.sin(k * 0.15) + 15 * calc.sin(k * 1.1)
    let c = if calc.rem(k, 5) == 0 { cs.at(2) } else if calc.rem(k, 7) == 0 { cs.at(3) } else { cs.at(1) }
    draw.circle(P(x, y), radius: 2.8pt, fill: c, stroke: none)
  }
  // 右侧红色团（两簇）
  for k in range(260) {
    let x = 560 + 55 * calc.sin(k * 1.31) * calc.sin(k * 0.17) + 40 * calc.cos(k * 0.41)
    let y = 300 + 40 * calc.cos(k * 1.13) * calc.sin(k * 0.23)
    draw.circle(P(x, y), radius: 2.8pt, fill: cs.at(0), stroke: none)
  }
  // 中部过渡带
  for k in range(100) {
    let x = 360 + 90 * calc.sin(k * 0.67) * calc.sin(k * 0.19)
    let y = 250 + 65 * calc.cos(k * 0.71)
    let c = if calc.rem(k, 3) == 0 { cs.at(2) } else if calc.rem(k, 3) == 1 { cs.at(1) } else { cs.at(3) }
    draw.circle(P(x, y), radius: 2.7pt, fill: c, stroke: none)
  }
  t(P, 430, 615, [axis1], size: 10pt, anchor: "center")
  t(P, 30, 300, [axis2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((165, [-25]), (355, [0]), (545, [25]), (735, [50])) { t(P, x, 590, s, size: 8pt, anchor: "center") }
  for (y, s) in ((60, [20]), (180, [0]), (300, [-20]), (540, [-40])) { t(P, 90, y, s, size: 8pt, anchor: "end") }
})
