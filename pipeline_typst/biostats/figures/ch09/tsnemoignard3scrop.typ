#import "../_vec_common.typ": *
// t-SNE 三维视图（第二视角，taxis1/2/3），按细胞群着色
#fig(744, 642, 11 / 744, P => {
  let st = (paint: rgb("#303030"), thickness: 1.1pt)
  // 三维透视盒
  draw.line(P(140, 120), P(510, 70), P(700, 105), P(330, 155), closed: true, stroke: st)
  draw.line(P(140, 120), P(150, 560), P(590, 610), P(510, 70), stroke: st)
  draw.line(P(590, 610), P(710, 560), P(700, 105), stroke: st)
  draw.line(P(330, 155), P(320, 570), P(590, 610), stroke: st)
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#984ea3"), rgb("#ff7f00"))
  // 顶部紫色/蓝色带
  for k in range(280) {
    let q = k / 279
    let x = 380 + 190 * q + 18 * calc.sin(k * 1.1)
    let y = 190 + 25 * calc.sin(q * 5) + 18 * calc.cos(k * 0.83)
    let c = if q < 0.35 { cs.at(3) } else if q < 0.55 { cs.at(1) } else if q < 0.8 { cs.at(4) } else { cs.at(2) }
    draw.circle(P(x, y), radius: 2.2pt, fill: c, stroke: none)
  }
  // 右侧向下延伸的混合带（绿/橙/蓝）
  for k in range(220) {
    let q = k / 219
    let x = 560 + 20 * calc.sin(q * 7) + 15 * calc.cos(k * 0.9)
    let y = 210 + 150 * q + 12 * calc.sin(k * 1.7)
    let c = if calc.rem(k, 4) == 0 { cs.at(2) } else if calc.rem(k, 4) == 1 { cs.at(4) } else if calc.rem(k, 4) == 2 { cs.at(1) } else { cs.at(0) }
    draw.circle(P(x, y), radius: 2.2pt, fill: c, stroke: none)
  }
  // 左侧孤立小蓝/绿/紫簇
  for k in range(70) {
    let x = 200 + 32 * calc.sin(k * 1.3) * calc.sin(k * 0.3)
    let y = 380 + 28 * calc.cos(k * 0.9)
    let c = if calc.rem(k, 3) == 0 { cs.at(1) } else if calc.rem(k, 3) == 1 { cs.at(2) } else { cs.at(3) }
    draw.circle(P(x, y), radius: 2.2pt, fill: c, stroke: none)
  }
  // 下部红色带
  for k in range(200) {
    let q = k / 199
    let x = 330 + 100 * q + 25 * calc.sin(q * 9) + 10 * calc.sin(k * 1.3)
    let y = 430 + 120 * q + 18 * calc.cos(q * 7)
    draw.circle(P(x, y), radius: 2.2pt, fill: cs.at(0), stroke: none)
  }
  // 坐标标签
  t(P, 300, 40, [taxis1], size: 12pt, anchor: "center")
  t(P, 640, 35, [taxis2], size: 11pt, anchor: "center")
  t(P, 665, 270, [taxis3], size: 11pt, anchor: "center")
  for (s, x, y) in (("-15", 665, 45), ("-10", 680, 80), ("-5", 700, 80), ("0", 710, 80), ("5", 720, 90)) {
    t(P, x, y, s, size: 8pt, anchor: "center")
  }
  for (s, y) in (("-20", 120), ("0", 180), ("20", 240), ("40", 300)) { t(P, 700, y, s, size: 8pt) }
  for (s, x) in (("40", 230), ("20", 310), ("0", 390), ("-20", 470), ("-40", 560)) { t(P, x, 625, s, size: 8pt, anchor: "center") }
})
