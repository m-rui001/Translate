// 图 13.9 单缝最大线长 l 对屏蔽效能 SE 的影响（双对数/半对数曲线族）
#import "./_kit.typ": *
#fig(426, 369, 11.5, u => {
  let x0 = 118.0
  let y0 = 340.0
  let x1 = 410.0
  let y1 = 44.0
  let lx(f) = x0 + (calc.log(f) - 1) / 9.0 * (x1 - x0)
  let ly(v) = y0 - v / 200.0 * (y0 - y1)
  for i in range(0, 10) {
    let x = x0 + i * (x1 - x0) / 9.0
    ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#c8c8c8"))
    let lab = if i == 0 { "10" } else if i == 1 { "100" } else if i == 2 { "1k" } else if i == 3 { "10k" } else if i == 4 { "100k" } else if i == 5 { "1M" } else if i == 6 { "10M" } else if i == 7 { "100M" } else if i == 8 { "1G" } else { "10G" }
    txt(u, x, y0 + 12, lab, size: 5.8pt)
  }
  for i in range(0, 11) {
    let y = y0 - i * (y0 - y1) / 10.0
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#c8c8c8"))
    txt(u, x0 - 6, y, str(i * 20), size: 5.8pt, anchor: "right")
  }
  rect(u, x0, y1, x1, y0, stroke: 0.7pt + ink)
  txt(u, 264, y0 + 28, "频率[赫兹]", size: 7.5pt)
  txt(u, 50, 200, "屏蔽效能 SE [dB]", size: 7.5pt, angle: 90deg)
  // 各线长曲线：SE = 190 - 20 log10(l/5) - 20 log10(f/10)
  let mats = ((5, "5毫米", rgb("#1f4e9c")), (10, "10毫米", rgb("#c0392b")), (20, "20毫米", rgb("#555555")), (50, "50毫米", rgb("#c9a227")), (100, "100毫米", rgb("#2f9a8a")), (200, "200毫米", rgb("#2e8b57")), (500, "500毫米", rgb("#7a6ab0")), (1000, "1000毫米", rgb("#6a3d9a")))
  for m in mats {
    let l = m.at(0)
    let base = 190.0 - 20.0 * calc.log(l / 5.0) / calc.log(10)
    let pts = range(0, 60).map(i => {
      let f = calc.pow(10, 1 + i * 9.0 / 59.0)
      let v = base - 20.0 * calc.log(f / 10.0) / calc.log(10)
      (lx(f), ly(calc.max(0.0, calc.min(200.0, v))))
    })
    curve(u, pts, stroke: 1.2pt + m.at(2))
  }
  // 图例
  for (i, m) in mats.enumerate() {
    let y = 54 + i * 17
    ln(u, (240, y), (266, y), stroke: 1.2pt + m.at(2))
    txt(u, 270, y, m.at(1), size: 6pt, anchor: "left")
  }
  // 大括号
  ln(u, (342, 56), (342, 188), stroke: 0.6pt + ink)
  curve(u, ((342, 56), (350, 56), (350, 66), (342, 68)), stroke: 0.6pt + ink)
  txt(u, 356, 100, "单缝最大长度", size: 5.8pt, angle: 90deg)
  txt(u, 368, 100, "$l$", size: 5.8pt, angle: 90deg)
})
