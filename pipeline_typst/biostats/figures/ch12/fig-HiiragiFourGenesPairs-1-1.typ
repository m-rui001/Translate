#import "../_vec_common.typ": *
// 四个基因的两两成对散点图矩阵（Fn1/Tim2/Sox7/Gata4），底色按胚胎天数分区
#fig(960, 960, 11.5 / 960, P => {
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let genes = ("Fn1", "Tim2", "Sox7", "Gata4")
  let x0 = 50
  let y0 = 60
  let s = 190
  let gap = 70
  // 底色：三块着色区域（E3.25 粉红、E3.5 绿、E4.5 蓝）
  let regions = (rgb("#f8b0b0"), rgb("#8fd8a0"), rgb("#a8c8f8"))
  for r in range(4) {
    for c in range(4) {
      if r == c { continue }
      let xa = x0 + c * (s + gap)
      let ya = y0 + r * (s + gap)
      draw.rect(P(xa, ya), P(xa + s, ya + s), fill: regions.at(calc.rem(r + c, 3)), stroke: (paint: rgb("#999999"), thickness: 0.6pt))
      // 散点：按对角线分区
      for k in range(38) {
        let u = (calc.sin(k * 1.3 + r) + 1) / 2
        let v = (calc.sin(k * 0.7 + c + 1) + 1) / 2
        let fillc = if k < 14 { regions.at(0) } else if k < 26 { regions.at(1) } else { regions.at(2) }
        let cc = (rgb("#d05a5a"), rgb("#2a8a3a"), rgb("#2a5ad0")).at(if k < 14 { 0 } else if k < 26 { 1 } else { 2 })
        draw.circle(P(xa + 20 + 150 * u, ya + 170 - 140 * v), radius: 2.4pt, fill: cc, stroke: none)
      }
      // 轴刻度
      for k in range(4) {
        t(P, xa + 20 + k * 45, ya + s + 14, str(2 * k + 4), size: 6pt, anchor: "center")
        t(P, xa - 6, ya + s - 15 - k * 45, str(2 * k + 4), size: 6pt, anchor: "end")
      }
      if r == 3 { t(P, xa + s / 2, ya + s + 34, genes.at(c), size: 9pt, anchor: "center") }
      if c == 0 { t(P, xa - 34, ya + s / 2, genes.at(r), size: 9pt, anchor: "center", rot: 90deg) }
    }
  }
  // 图例
  t(P, 840, 150, [cdhat], size: 9pt)
  for (i, (c, s)) in ((rgb("#f8b0b0"), "E3.25"), (rgb("#8fd8a0"), "E3.5"), (rgb("#a8c8f8"), "E4.5")).enumerate() {
    draw.rect(P(840, 180 + i * 28), P(870, 202 + i * 28), fill: c, stroke: none)
    t(P, 878, 198 + i * 28, s, size: 7.5pt)
  }
  t(P, 840, 320, [Embryonic.day], size: 9pt)
  for (i, (c, s)) in ((rgb("#d05a5a"), "E3.25"), (rgb("#2a8a3a"), "E3.5"), (rgb("#2a5ad0"), "E4.5")).enumerate() {
    draw.circle(P(850, 355 + i * 28), radius: 4pt, fill: c, stroke: none)
    t(P, 864, 360 + i * 28, s, size: 7.5pt)
  }
})
