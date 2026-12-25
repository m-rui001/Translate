// 图 13.13 实心屏蔽（Solid shield）与编织屏蔽（Braided shield）的转移阻抗 Zt 随频率变化
#import "./_kit.typ": *
#fig(783, 308, 12.5, u => {
  let x0 = 102.0
  let y0 = 250.0
  let x1 = 760.0
  let y1 = 24.0
  // 频率 10kHz..100MHz（4 个十倍频）；Zt/RDC 0.001..100（5 个十倍频）
  let lx(f) = x0 + (calc.log(f) - calc.log(1e4)) / 4.0 * (x1 - x0)
  let ly(z) = y0 - (calc.log(z) - calc.log(0.001)) / 5.0 * (y0 - y1)
  for i in range(0, 5) {
    let x = x0 + i * (x1 - x0) / 4.0
    ln(u, (x, y1), (x, y0), stroke: 0.4pt + rgb("#c8c8c8"))
    let lab = if i == 0 { "10 kHz" } else if i == 1 { "100 kHz" } else if i == 2 { "1 MHz" } else if i == 3 { "10 MHz" } else { "100 MHz" }
    if i == 4 {
      txt(u, 778, y0 + 12, lab, size: 6.5pt, anchor: "east")
    } else {
      txt(u, x, y0 + 12, lab, size: 6.5pt)
    }
  }
  for (v, lab) in ((100, "100"), (10, "10"), (1, "1"), (0.1, "0.1"), (0.01, "0.01"), (0.001, "0.001")) {
    let y = ly(v)
    ln(u, (x0, y), (x1, y), stroke: 0.4pt + rgb("#c8c8c8"))
    txt(u, x0 - 8, y, lab, size: 6.5pt, anchor: "right")
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  txt(u, 430, y0 + 38, "频率 f [Hz]", size: 8pt)
  txt(u, 20, 140, "$Z_t \\/ R_\"DC\"$", size: 8pt, angle: 90deg)
  // 实心屏蔽（蓝色）：平坦 1 后下降，谐振后 1/f 滚降
  curve(u, ((lx(1e4), ly(1.0)), (lx(1e5), ly(1.0)), (lx(3e5), ly(0.98)), (lx(1e6), ly(0.85)), (lx(2e6), ly(0.45)), (lx(3e6), ly(0.05)), (lx(4e6), ly(0.05)), (lx(6e6), ly(0.18)), (lx(1e7), ly(0.012)), (lx(2e7), ly(0.002)), (lx(1.2e7), ly(0.001))), stroke: 1.3pt + rgb("#1f4e9c"))
  // 编织屏蔽（灰色）：下降后随频率上升
  curve(u, ((lx(1e4), ly(1.0)), (lx(1e5), ly(1.0)), (lx(4e5), ly(0.95)), (lx(1e6), ly(0.82)), (lx(2e6), ly(0.55)), (lx(3e6), ly(0.16)), (lx(4e6), ly(0.05)), (lx(6e6), ly(0.09)), (lx(1e7), ly(0.22)), (lx(3e7), ly(0.6)), (lx(1e8), ly(1.6))), stroke: 1.3pt + rgb("#8a8a8a"))
  // 标注（单行，置于曲线空白区，避免行距不足导致重叠）
  txt(u, 700, 72, "编织屏蔽", size: 7pt, fill: rgb("#777777"))
  txt(u, 480, 225, "实心屏蔽", size: 7pt, fill: rgb("#1f4e9c"))
})
