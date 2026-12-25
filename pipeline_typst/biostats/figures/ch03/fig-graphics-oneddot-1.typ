// 图 3.18 —— 四个基因表达值的抖动散点图（原图 800×800，ggplot 风格）
// x=gene（Fgf4/Gata4/Gata6/Sox2），y=value；点按基因着色并带水平抖动。
#import "/figures/_vec_common.typ": *
#let W = 800
#let H = 800
#let u = 10 / W
#let genes = (("Fgf4", rgb("#F8766D"), 130, (2.8, 3.0, 3.1, 3.4, 4.2, 6.4, 8.8, 9.1, 10.3, 10.8, 11.2, 11.6, 12.2)), ("Gata4", rgb("#7CAF00"), 270, (4.1, 4.2, 4.3, 4.5, 5.0, 5.3, 6.0, 6.6, 8.2, 8.5, 9.2, 10.2)), ("Gata6", rgb("#00BFC4"), 410, (4.0, 4.1, 4.3, 4.5, 5.0, 5.3, 6.1, 6.5, 7.3, 7.8, 8.8)), ("Sox2", rgb("#C77CFF"), 550, (1.8, 2.0, 2.2, 2.5, 3.5, 4.5, 6.0, 8.5, 9.5, 10.5, 11.4, 11.8, 12.4)))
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
  for (gi, (lab, col, xc, levels)) in genes.enumerate() {
    let n = 0
    for lv in levels {
      // 主簇稠密、其余稀疏
      let cnt = if lv == levels.at(0) { 46 } else if lv < 4.8 { 26 } else if lv < 7.0 { 20 } else if lv < 8.8 { 8 } else if lv < 10.0 { 14 } else { 7 }
      for j in range(cnt) {
        let jx = (rnd(gi * 100 + n, 1) - 0.5) * 66
        let dy = (rnd(gi * 100 + n, 2) - 0.5) * 0.42
        draw.circle(P(xc + jx, y(lv + dy)), radius: 4.3 * u, fill: col, stroke: none)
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
  for (i, (lab, col, xc, levels)) in genes.enumerate() {
    let yy = ly + i * 42
    draw.circle(P(lx + 16, yy + 20), radius: 6 * u, fill: col, stroke: none)
    t(P, lx + 30, yy + 26, lab, size: 9pt, anchor: "start")
  }
}, size: 8pt)
