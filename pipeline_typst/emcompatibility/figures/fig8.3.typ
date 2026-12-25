// 图 8.3 波阻抗随距离变化（电偶极子、磁偶极子与平面波）
#import "./_kit.typ": *
#fig(663, 395, 12.5, u => {
  // 双对数坐标系：x: 0.01..100，y: 1..100000
  let x0 = 65.0
  let y0 = 345.0
  let x1 = 625.0
  let y1 = 60.0
  let lx(v) = x0 + (calc.log(v) - calc.log(0.01)) / (calc.log(100) - calc.log(0.01)) * (x1 - x0)
  let ly(v) = y0 - (calc.log(v) - calc.log(1)) / (calc.log(100000) - calc.log(1)) * (y0 - y1)
  // 网格与刻度
  for (k, lab) in ((0.01, "0.01"), (0.1, "0.1"), (1.0, "1"), (10.0, "10"), (100.0, "100")) {
    ln(u, (lx(k), y1), (lx(k), y0), stroke: 0.5pt + ink)
    txt(u, lx(k), y0 + 12, lab, size: 6.5pt)
  }
  for (k, lab) in ((1.0, "1"), (10.0, "10"), (100.0, "100"), (1000.0, "1 000"), (10000.0, "10 000"), (100000.0, "100 000")) {
    ln(u, (x0, ly(k)), (x1, ly(k)), stroke: 0.5pt + ink)
    txt(u, x0 - 6, ly(k), lab, size: 6.2pt, anchor: "right")
  }
  // 次网格（对数小刻度，淡灰）
  for dec in (0.01, 0.1, 1.0, 10.0) {
    for m in range(2, 10) {
      let x = lx(dec * m)
      ln(u, (x, y1), (x, y0), stroke: 0.25pt + rgb("#c8c8c8"))
    }
  }
  for dec in (1.0, 10.0, 100.0, 1000.0, 10000.0) {
    for m in range(2, 10) {
      let y = ly(dec * m)
      ln(u, (x0, y), (x1, y), stroke: 0.25pt + rgb("#c8c8c8"))
    }
  }
  // 轴标题
  txt(u, x0 - 52, 205, "波阻抗 $Z_W$ [$Omega$]", size: 8pt, angle: 90deg)
  txt(u, 340, 382, "距离 $d$ 来自辐射源[$lambda \\/ (2 pi)$]", size: 8pt)
  // 渐近线（平面波 377 Ω）与过渡区
  let eta = 377.0
  ln(u, (lx(0.35), ly(eta)), (lx(100), ly(eta)), stroke: 0.6pt + gray, dash: (5pt, 3pt))
  // 电偶极子曲线：近场 1/(d) 上升，过渡到 377，随后近似水平
  let edip = ((0.01, 30000.0), (0.02, 11000.0), (0.04, 4800.0), (0.08, 2100.0), (0.15, 1050.0), (0.3, 540.0), (0.5, 400.0), (0.8, 300.0), (1.2, 245.0), (2.0, 290.0), (3.0, 350.0), (5.0, 372.0), (10.0, 377.0), (100.0, 377.0))
  let mdip = ((0.01, 4.5), (0.02, 8.5), (0.04, 17.0), (0.08, 34.0), (0.15, 65.0), (0.3, 125.0), (0.5, 190.0), (0.8, 290.0), (1.0, 330.0), (1.5, 320.0), (2.0, 350.0), (3.0, 372.0), (5.0, 377.0), (10.0, 377.0), (100.0, 377.0))
  curve(u, edip.map(p => (lx(p.at(0)), ly(p.at(1)))), stroke: 1.0pt + blue)
  curve(u, mdip.map(p => (lx(p.at(0)), ly(p.at(1)))), stroke: 1.0pt + orange)
  // 过渡区水平短虚线
  ln(u, (lx(0.9), ly(135)), (lx(1.5), ly(135)), stroke: 0.6pt + gray, dash: (3pt, 2pt))
  // 标注
  txt(u, 150, 55, "电偶极子： $E prop 1\\/d$, $H prop 1\\/d^2$", size: 6.8pt, anchor: "left")
  txt(u, 86, 68, "$Z_W = (eta lambda) \\/ (2 pi d) = 1 \\/ (2 pi f epsilon_0 d)$", size: 6.8pt, anchor: "left")
  txt(u, 180, 272, "渐近线", size: 6.8pt)
  txt(u, 180, 286, "（近似值）", size: 6.8pt)
  arr(u, (232, 270), (255, 240), col: ink, t: 0.5pt, scale: 0.35)
  txt(u, 95, 320, "$Z_W = (mu_0 2 pi f d) = 2 pi f mu_0 d$", size: 6.8pt, anchor: "left")
  txt(u, 95, 334, "磁偶极子： $E prop 1\\/d^2$, $H prop 1\\/d^3$", size: 6.8pt, anchor: "left")
  txt(u, 445, 190, "$Z_W = eta = eta_0 approx 377 \\ Omega$", size: 6.8pt, anchor: "left")
  txt(u, 445, 214, "电磁场、平面波", size: 6.8pt, anchor: "left")
  txt(u, 445, 228, "$E prop 1\\/d$, $H prop 1\\/d$", size: 6.8pt, anchor: "left")
  // 近场/过渡/远场分区
  let ay = 326.0
  ln(u, (x0, ay), (lx(0.7), ay), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35, fill: ink))
  txt(u, (x0 + lx(0.7)) / 2, ay + 12, "近场", size: 7pt, weight: "bold")
  ln(u, (lx(0.7), ay), (lx(6.0), ay), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35, fill: ink))
  txt(u, (lx(0.7) + lx(6.0)) / 2, ay + 12, "过渡", size: 7pt, weight: "bold")
  ln(u, (lx(6.0), ay), (x1, ay), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35, fill: ink))
  txt(u, (lx(6.0) + x1) / 2, ay + 12, "远场", size: 7pt, weight: "bold")
})
