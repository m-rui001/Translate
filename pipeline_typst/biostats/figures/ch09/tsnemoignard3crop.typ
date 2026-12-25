#import "../_vec_common.typ": *
// t-SNE 三维视图（taxis1/2/3），按细胞群着色
#fig(746, 646, 11 / 746, P => {
  // 三维透视盒
  let st = (paint: rgb("#303030"), thickness: 1.1pt)
  draw.line(P(120, 55), P(590, 110), P(700, 160), P(240, 100), closed: true, stroke: st)
  draw.line(P(120, 55), P(140, 520), P(590, 610), P(590, 110), stroke: st)
  draw.line(P(590, 610), P(700, 590), P(700, 160), stroke: st)
  draw.line(P(240, 100), P(250, 530), P(590, 610), stroke: st)
  // 坐标标签与刻度
  t(P, 440, 35, [taxis2], size: 12pt, anchor: "center")
  t(P, 150, 30, [taxis1], size: 9pt)
  t(P, 500, 95, [taxis1], size: 9pt)
  t(P, 45, 300, [taxis3], size: 12pt, anchor: "center")
  for (s, x, y, r) in (("-15", 150, 55, 0), ("-10", 240, 45, 0), ("-5", 340, 45, 0), ("0", 430, 55, 0), ("5", 510, 65, 0), ("10", 590, 85, 0)) {
    t(P, x, y, s, size: 9pt, anchor: "center")
  }
  for (s, x, y) in (("-20", 95, 540), ("0", 140, 570), ("20", 190, 600), ("40", 230, 630)) { t(P, x, y, s, size: 9pt, anchor: "center") }
  for (s, y) in (("-20", 150), ("0", 220), ("20", 290), ("40", 360)) { t(P, 75, y, s, size: 9pt, anchor: "center") }
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#984ea3"), rgb("#ff7f00"))
  // 上部紫色团
  for k in range(240) {
    let x = 400 + 80 * calc.sin(k * 0.71) * calc.sin(k * 0.13)
    let y = 180 + 65 * calc.cos(k * 0.53) - 20 * calc.sin(k * 0.31)
    draw.circle(P(x, y), radius: 2.2pt, fill: if calc.rem(k, 9) == 0 { cs.at(4) } else { cs.at(3) }, stroke: none)
  }
  // 中部蓝/绿/橙混合带
  for k in range(220) {
    let q = k / 219
    let x = 340 + 150 * q + 25 * calc.sin(k * 0.9)
    let y = 300 + 22 * calc.cos(k * 0.83) + 12 * calc.sin(k * 1.7)
    let c = if calc.rem(k, 5) == 0 { cs.at(0) } else if calc.rem(k, 5) == 1 { cs.at(1) } else if calc.rem(k, 5) == 2 { cs.at(2) } else if calc.rem(k, 5) == 3 { cs.at(3) } else { cs.at(4) }
    draw.circle(P(x, y), radius: 2.2pt, fill: c, stroke: none)
  }
  // 下部红色带
  for k in range(200) {
    let q = k / 199
    let x = 300 + 210 * q + 15 * calc.sin(k * 1.1)
    let y = 410 + 35 * q + 20 * calc.sin(q * 8) + 8 * calc.cos(k * 1.9)
    draw.circle(P(x, y), radius: 2.2pt, fill: cs.at(0), stroke: none)
  }
})
