#import "../_vec_common.typ": *
// 标准化 PCA 三维得分图（按聚类簇着色）
#fig(694, 489, 11 / 694, P => {
  let st = (paint: rgb("#404040"), thickness: 0.8pt)
  draw.line(P(150, 60), P(560, 60), P(560, 290), P(150, 290), closed: true, stroke: st)
  draw.line(P(150, 60), P(115, 110), P(115, 330), P(150, 290), stroke: st)
  draw.line(P(115, 110), P(525, 110), P(560, 60), stroke: st)
  draw.line(P(540, 300), P(575, 340), P(525, 110), stroke: (paint: rgb("#404040"), thickness: 0.6pt))
  t(P, 355, 305, [Axis1], size: 6.5pt, anchor: "center")
  t(P, 95, 195, [Axis3], size: 6.5pt, anchor: "center", rot: 90deg)
  t(P, 140, 100, [Axis2], size: 6.5pt, anchor: "center")
  for (i, s) in ([-10], [-5], [0], [5], [10], [15]).enumerate() { t(P, 180 + i * 58, 315, s, size: 5pt, anchor: "center") }
  for (i, s) in ([15], [10], [5], [0], [-5], [-10]).enumerate() { t(P, 130 - i * 3, 110 + i * 34, s, size: 5pt, anchor: "end") }
  for (i, s) in ([15], [10], [5], [0], [-5], [-10]).enumerate() { t(P, 578, 100 + i * 34, s, size: 5pt) }
  let cs = (rgb("#e41a1c"), rgb("#377eb8"), rgb("#4daf4a"), rgb("#984ea3"), rgb("#ff7f00"), rgb("#f2d21a"), rgb("#00bcd4"), rgb("#795548"), rgb("#aaaaaa"))
  // 左上簇（蓝/紫/青/红）
  for k in range(280) {
    let x = 215 + 80 * calc.sin(k * 0.71) * calc.sin(k * 0.13) + 20 * calc.cos(k * 0.41)
    let y = 235 - 30 * calc.sin(k * 0.53) + 18 * calc.cos(k * 0.23)
    let c = if k < 100 { cs.at(1) } else if k < 170 { cs.at(4) } else if k < 220 { cs.at(6) } else { cs.at(0) }
    draw.circle(P(x, y), radius: 1.5pt, fill: c, stroke: none)
  }
  // 上方青色簇（大弧）
  for k in range(160) {
    let q = k / 159
    let x = 260 + 140 * q + 12 * calc.sin(k * 1.3)
    let y = 210 - 120 * calc.sin(q * 2.4) + 15 * calc.cos(k * 1.1)
    draw.circle(P(x, y), radius: 1.5pt, fill: cs.at(6), stroke: none)
  }
  // 右侧橙色簇与灰色小簇
  for k in range(80) {
    let x = 430 + 28 * calc.sin(k * 1.1) * calc.sin(k * 0.3)
    let y = 235 + 28 * calc.cos(k * 0.9)
    draw.circle(P(x, y), radius: 1.5pt, fill: if k < 50 { cs.at(4) } else { cs.at(8) }, stroke: none)
  }
})
