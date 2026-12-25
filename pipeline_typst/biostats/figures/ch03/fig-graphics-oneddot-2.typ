// 图 3.19 —— 四个基因表达值的抖动散点图（小点版本，原图 800×800，ggplot 风格）
// 布局同图 3.18，但点更小、抖动范围更大，离散基因仍呈纵向条带。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 800
#let u = 10 / W
#let genes = (("Fgf4", rgb("#F8766D")), ("Gata4", rgb("#7CAF00")), ("Gata6", rgb("#00BFC4")), ("Sox2", rgb("#C77CFF")))
#let rnd(i, k) = {
  let s = calc.sin(i * 91.7 + k * 37.3) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 640
  let py0 = 22
  let py1 = 700
  let y(v) = 690 - (v - 1.5) / 11.3 * 650
  gpanel(P, px0, py0, px1, py1, xg: (130, 270, 410, 550), yg: (y(2.5), y(5.0), y(7.5), y(10.0), y(12.5)))
  for (gi, (lab, col)) in genes.enumerate() {
    let xc = 130 + gi * 140
    // 每个基因生成若干纵向条带：中心值 + 条带内点数 + 纵向扩散
    let bands = if gi == 0 { ((2.9, 55, 0.22), (3.5, 8, 0.12), (4.1, 10, 0.15), (6.5, 6, 0.12), (8.8, 6, 0.12), (10.3, 14, 0.2), (10.9, 10, 0.2), (11.5, 12, 0.2), (12.1, 6, 0.15)) } else if gi == 1 { ((4.3, 80, 0.28), (5.2, 18, 0.3), (6.0, 10, 0.25), (6.7, 6, 0.15), (8.4, 10, 0.25), (9.2, 6, 0.2), (10.2, 8, 0.2)) } else if gi == 2 { ((4.2, 70, 0.28), (5.1, 14, 0.2), (6.3, 14, 0.28), (7.2, 8, 0.2), (8.0, 6, 0.2), (8.8, 4, 0.1)) } else { ((2.3, 70, 0.35), (3.5, 8, 0.2), (4.6, 10, 0.25), (6.0, 8, 0.25), (8.6, 6, 0.2), (9.7, 10, 0.3), (10.6, 16, 0.35), (11.3, 20, 0.35), (12.0, 10, 0.25)) }
    let n = 0
    for (lv, cnt, spread) in bands {
      for j in range(cnt) {
        let jx = (rnd(gi * 200 + n, 5) - 0.5) * 50
        let dy = (rnd(gi * 200 + n, 6) - 0.5) * 2 * spread
        draw.circle(P(xc + jx, y(lv + dy)), radius: 2.6 * u, fill: col, stroke: none)
        n += 1
      }
    }
  }
  for (xc, lab) in ((130, "Fgf4"), (270, "Gata4"), (410, "Gata6"), (550, "Sox2")) {
    t(P, xc, py1 + 24, lab, size: 10pt, anchor: "center")
  }
  for v in (2.5, 5.0, 7.5, 10.0, 12.5) { t(P, px0 - 8, y(v), str(v), size: 9.5pt, anchor: "end") }
  t(P, 345, 785, "基因", size: 12pt, anchor: "center")
  t(P, 20, 360, "值", size: 12pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 690
  let ly = 300
  t(P, lx + 38, ly - 22, "基因", size: 10.5pt, anchor: "center")
  for (i, (lab, col)) in genes.enumerate() {
    let yy = ly + i * 42
    draw.circle(P(lx + 16, yy + 20), radius: 4 * u, fill: col, stroke: none)
    t(P, lx + 30, yy + 26, lab, size: 9pt, anchor: "start")
  }
}, size: 8pt)
