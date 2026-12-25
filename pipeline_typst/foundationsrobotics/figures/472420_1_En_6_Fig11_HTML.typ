// 图 6.11  正态分布数据的频率直方图与概率密度函数（左：集中趋势；右：与正态分布对比）
// 原图 1359×476
#import "_kit.typ": *
#fig(1359, 476, wcm: 14, h => {
  let (P, rect, txt, ln, curve) = (h.P, h.rect, h.txt, h.ln, h.curve)
  let bgc = rgb("#ebebeb")
  let bar = rgb("#6a5fa8")
  let darkbar = rgb("#2e3f9a")
  let sans = "Arial"

  // ================= 左图 =================
  let LX0 = 58
  let LX1 = 660
  let LY0 = 8
  let LB = 377
  rect(LX0, LY0, LX1, LB, fill: bgc, stroke: none)
  // 坐标映射
  let LX(k) = 96.5 + 30 * (k - 2)
  let LY(v) = LB - v * 37.5
  // 网格
  for v in (1.5, 3, 4.5, 6, 7.5, 9) {
    ln((LX0, LY(v)), (LX1, LY(v)), stroke: st(white, 1.2pt))
  }
  for k in range(2, 21) {
    ln((LX(k) - 7, LY0), (LX(k) - 7, LB), stroke: st(white, 1.2pt))
  }
  // 柱数据（x=2..20 的频数）
  let counts = (2, 2, 2, 5, 7, 3, 10, 7, 10, 8, 6, 4, 7, 6, 4, 1, 2, 1, 3)
  for (i, c) in counts.enumerate() {
    let k = i + 2
    let cx = LX(k)
    let col = if k == 8 { darkbar } else { bar }
    rect(cx - 7.5, LY(c), cx + 7.5, LB, fill: col, stroke: none)
  }
  // 均值实线 / 中位数虚线（约 x=10.2 / 9.9）
  let xmean = 137 + 9.2 * 30
  ln((137 + 9.05 * 30, LY0), (137 + 9.05 * 30, LB), stroke: st(rgb("#6a3fa0"), 1.4pt, dash: "dashed"))
  ln((137 + 9.25 * 30, LY0), (137 + 9.25 * 30, LB), stroke: st(ink, 1.6pt))
  // 刻度
  for v in (0, 3, 6, 9) {
    txt(48, LY(v) + 6, str(v), size: 9.5pt, anchor: "east", font: sans)
  }
  for k in range(1, 21) {
    let xx = if k == 1 { 66.5 } else { LX(k) + 1 }
    txt(xx, 402, str(k), size: 8pt, font: sans)
  }
  txt(22, 200, [频率], size: 11pt, angle: -90deg, font: sans)
  txt(360, 450, [机器人数量], size: 10.5pt, font: sans)

  // ================= 右图 =================
  let RX0 = 742
  let RX1 = 1354
  let RY0 = 0
  let RB = 377
  rect(RX0, RY0, RX1, RB, fill: bgc, stroke: none)
  let RX(k) = 819 + 28.6 * (k - 2)
  let RY(d) = RB - d * 1500
  // 网格
  for d in (0.025, 0.05, 0.075, 0.1, 0.125, 0.15, 0.175, 0.2) {
    ln((RX0, RY(d)), (RX1, RY(d)), stroke: st(white, 1.2pt))
  }
  for k in range(2, 21) {
    ln((RX(k) - 7, RY0), (RX(k) - 7, RB), stroke: st(white, 1.2pt))
  }
  // 柱数据（概率密度）
  let dens = (0.043, 0.043, 0.043, 0.130, 0.173, 0.076, 0.238, 0.173, 0.217, 0.196, 0.152, 0.109, 0.173, 0.152, 0.109, 0.032, 0.043, 0.022, 0.065)
  for (i, d) in dens.enumerate() {
    let k = i + 2
    let cx = RX(k)
    rect(cx - 7, RY(d), cx + 7, RB, fill: bar, stroke: none)
  }
  // 两条拟合密度曲线：黑色实线、黑色点线
  let gauss(x, m, s, amp) = amp * calc.exp(-0.5 * ((x - m) / s) * ((x - m) / s))
  let solid = ()
  let dotted = ()
  for i in range(0, 61) {
    let x = RX(1) + i * (RX(21) - RX(1)) / 60
    solid.push((x, RY(gauss(x, 10.2, 4.2, 0.088))))
    dotted.push((x, RY(gauss(x, 10.6, 3.9, 0.090))))
  }
  curve(solid, stroke: st(ink, 1.4pt))
  // 点线：用短段交错近似
  let prev = dotted.at(0)
  for (i, pt) in dotted.enumerate() {
    if i > 0 and calc.rem(i, 2) == 0 {
      ln(prev, pt, stroke: st(ink, 1.3pt))
    }
    prev = pt
  }
  // 刻度
  for (d, lab) in ((0, "0.00"), (0.05, "0.05"), (0.10, "0.10"), (0.15, "0.15"), (0.20, "0.20")) {
    txt(732, RY(d) + 6, lab, size: 9pt, anchor: "east", font: sans)
  }
  for k in range(1, 21) {
    let xx = if k == 1 { 804 } else { RX(k) }
    txt(xx, 402, str(k), size: 8pt, font: sans)
  }
  txt(676, 200, [概率密度函数], size: 10pt, angle: -90deg, font: sans)
  txt(1040, 450, [机器人数量], size: 10.5pt, font: sans)
})
