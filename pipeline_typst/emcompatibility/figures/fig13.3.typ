// 图 13.3 屏蔽效能 SE、反射损耗 R、吸收损耗 A 与多次反射修正 M 随频率变化
#import "./_kit.typ": *
#fig(680, 280, 12.5, u => {
  let x0 = 86.0
  let y0 = 246.0
  let x1 = 660.0
  let y1 = 34.0
  // 频率 10Hz..10GHz（9 个十倍频），损耗 -50..300 dB
  let lx(f) = x0 + (calc.log(f) - calc.log(10)) / 9.0 * (x1 - x0)
  let ly(v) = y0 - (v + 50) / 350.0 * (y0 - y1)
  // 网格与刻度
  for i in range(0, 10) {
    let x = x0 + i * (x1 - x0) / 9.0
    ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#d5d5d5"))
    let lab = if i == 0 { "10赫兹" } else if i == 1 { "100赫兹" } else if i == 2 { "1kHz" } else if i == 3 { "10kHz" } else if i == 4 { "100kHz" } else if i == 5 { "1兆赫兹" } else if i == 6 { "10兆赫兹" } else if i == 7 { "100兆赫兹" } else if i == 8 { "1GHz" } else { "10GHz" }
    txt(u, x, y0 + 12, lab, size: 5.5pt)
  }
  for (v, lab) in ((300, "300"), (250, "250"), (200, "200"), (150, "150"), (100, "100"), (50, "50"), (0, "0"), (-50, "-50")) {
    let y = ly(v)
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#d5d5d5"))
    txt(u, x0 - 6, y, lab, size: 5.8pt, anchor: "right")
  }
  rect(u, x0, y1, x1, y0, stroke: 0.5pt + rgb("#999999"))
  txt(u, (x0 + x1) / 2, y0 + 26, "频率 f [Hz]", size: 7pt)
  txt(u, 30, 140, "损耗 [分贝]", size: 7pt, angle: 90deg)
  // 反射损耗 R（橙色虚线）
  curve(u, ((lx(10), ly(165)), (lx(100), ly(155)), (lx(1e3), ly(145)), (lx(1e4), ly(135)), (lx(1e5), ly(125)), (lx(1e6), ly(115)), (lx(1e7), ly(105)), (lx(1e8), ly(95)), (lx(1e9), ly(85)), (lx(1e10), ly(76))), stroke: 1.4pt + rgb("#d97706"), dash: (5pt, 3pt))
  // 吸收损耗 A（灰色虚线）：0 dB 到高频急升
  curve(u, ((lx(10), ly(0)), (lx(1e3), ly(0)), (lx(1e4), ly(1)), (lx(1e5), ly(3)), (lx(1e6), ly(10)), (lx(1e7), ly(40)), (lx(3e7), ly(80)), (lx(1e8), ly(150)), (lx(2e8), ly(240)), (lx(3e8), ly(300)), (lx(1e9), ly(390))), stroke: 1.4pt + rgb("#777777"), dash: (5pt, 3pt))
  // 多次反射修正 M（绿色虚线）：-40 渐升至 0
  curve(u, ((lx(10), ly(-40)), (lx(1e2), ly(-34)), (lx(1e3), ly(-26)), (lx(1e4), ly(-18)), (lx(1e5), ly(-10)), (lx(1e6), ly(-4)), (lx(1e7), ly(0)), (lx(1e10), ly(0))), stroke: 1.4pt + green, dash: (5pt, 3pt))
  // 总屏蔽效能 SE（蓝色实线）：R+A 曲线，低频 125，高频陡升超出图框
  curve(u, ((lx(10), ly(125)), (lx(1e2), ly(120)), (lx(1e3), ly(119)), (lx(1e4), ly(118)), (lx(1e5), ly(119)), (lx(1e6), ly(122)), (lx(1e7), ly(135)), (lx(3e7), ly(150)), (lx(1e8), ly(175)), (lx(2e8), ly(200)), (lx(4e8), ly(240)), (lx(8e8), ly(300))), stroke: 1.8pt + rgb("#1f4e9c"))
  // 图例
  let items = ((rgb("#d97706"), "反射损耗R", true), (rgb("#777777"), "吸收损失A", true), (green, "多次反射损耗校正M", true), (rgb("#1f4e9c"), "屏蔽效能SE", false))
  for (i, it) in items.enumerate() {
    let y = 46 + i * 14
    ln(u, (120, y), (148, y), stroke: 1.4pt + it.at(0), dash: if it.at(2) { (4pt, 2pt) } else { none })
    txt(u, 154, y, it.at(1), size: 6pt, anchor: "left")
  }
})
