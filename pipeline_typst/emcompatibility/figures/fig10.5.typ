// 图 10.5 PCB 走线与圆导线的单位长度电阻随频率变化（双对数）
#import "./_kit.typ": *
#fig(610, 291, 12.0, u => {
  let x0 = 88.0
  let y0 = 255.0
  let x1 = 592.0
  let y1 = 58.0
  // 频率 10 Hz..100 GHz 共 10 个十倍频；电阻 0.01..1000 Ω/m 共 5 个十倍频
  let lx(f) = x0 + (calc.log(f) - calc.log(10)) / (calc.log(1e11) - calc.log(10)) * (x1 - x0)
  let ly(r) = y0 - (calc.log(r) - calc.log(0.01)) / (calc.log(1000) - calc.log(0.01)) * (y0 - y1)
  // 网格
  for (f, lab) in ((10, "10"), (100, "100"), (1e3, "1kHz"), (1e4, "10kHz"), (1e5, "100kHz"), (1e6, "1兆赫兹"), (1e7, "10兆赫兹"), (1e8, "100兆赫兹"), (1e9, "1GHz"), (1e10, "10GHz"), (1e11, "100GHz")) {
    ln(u, (lx(f), y1), (lx(f), y0), stroke: 0.4pt + rgb("#d2d2d2"))
    ln(u, (lx(f), y1), (lx(f), y1 + 20), stroke: 0.4pt + rgb("#d2d2d2"))
    txt(u, lx(f), y0 + 14, lab, size: 5.8pt)
  }
  for (r, lab) in ((0.01, "0.01"), (0.1, "0.10"), (1.0, "1.00"), (10.0, "10.00"), (100.0, "100.00"), (1000.0, "1'000.00")) {
    ln(u, (x0, ly(r)), (x1, ly(r)), stroke: 0.4pt + rgb("#d2d2d2"))
    ln(u, (x0 - 5, ly(r)), (x0, ly(r)), stroke: 0.4pt + rgb("#d2d2d2"))
    txt(u, x0 - 8, ly(r), lab, size: 5.8pt, anchor: "right")
  }
  // 轴
  ln(u, (x0, y1), (x0, y0), stroke: 0.8pt + ink)
  ln(u, (x0, y0), (x1, y0), stroke: 0.8pt + ink)
  txt(u, 340, 285, "频率[赫兹]", size: 8pt)
  txt(u, 22, 160, "单位长度电阻R' [$Omega$/m]", size: 8pt, angle: 90deg)
  txt(u, x0 - 8, y1 - 10, "", size: 6pt)
  // 曲线 1：PCB 走线（蓝色）
  let pcb = (
    (10, 2.0), (1e4, 2.0), (1e5, 2.1), (1e6, 2.5), (1e7, 3.8), (1e8, 5.5),
    (1e9, 14.0), (1e10, 40.0), (1e11, 130.0),
  )
  pl(u, pcb.map(p => (lx(p.at(0)), ly(p.at(1)))), stroke: 1.0pt + rgb("#1f4e9c"))
  // 曲线 2：圆导线（橙色）
  let wire = (
    (10, 0.022), (1e4, 0.022), (1e5, 0.023), (1e6, 0.033), (1e7, 0.08), (1e8, 0.22),
    (1e9, 0.70), (1e10, 2.2), (1e11, 7.0),
  )
  pl(u, wire.map(p => (lx(p.at(0)), ly(p.at(1)))), stroke: 1.0pt + orange)
  // 图例
  ln(u, (105, 70), (132, 70), stroke: 1.0pt + rgb("#1f4e9c"))
  txt(u, 138, 70, "PCB走线（宽=0.25mm，高=35um）", size: 6.5pt, anchor: "left")
  ln(u, (105, 86), (132, 86), stroke: 1.0pt + orange)
  txt(u, 138, 86, "圆线(D=1mm)", size: 6.5pt, anchor: "left")
})
