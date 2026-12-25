// 图 13.4 反射损耗 R 随频率变化（电场源高 Zw、平面波 377Ω、磁场源低 Zw；不同距离 d）
#import "./_kit.typ": *
#fig(675, 401, 12.5, u => {
  let x0 = 60.0
  let y0 = 360.0
  let x1 = 655.0
  let y1 = 44.0
  // 频率 0.1kHz..10GHz 共 8 个十倍频；纵轴 0..300 dB
  let lx(f) = x0 + (calc.log(f) - calc.log(100)) / 8.0 * (x1 - x0)
  let ly(r) = y0 - r / 300.0 * (y0 - y1)
  for i in range(0, 9) {
    let x = x0 + i * (x1 - x0) / 8.0
    ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#d5d5d5"))
  }
  for i in range(0, 7) {
    let y = y0 - i * (y0 - y1) / 6.0
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#d5d5d5"))
    txt(u, x0 - 6, y, str(i * 50), size: 5.8pt, anchor: "right")
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + rgb("#555555"))
  for (i, lab) in ((0, "0.1kHz"), (1, "1kHz"), (2, "10kHz"), (3, "100kHz"), (4, "1兆赫"), (5, "10兆赫"), (6, "100兆赫"), (7, "1GHz"), (8, "10GHz")) {
    txt(u, x0 + i * (x1 - x0) / 8.0, y0 + 12, lab, size: 5.8pt)
  }
  txt(u, 356, y0 + 30, "频率 f [Hz]", size: 7.5pt)
  txt(u, 20, 200, "反射损耗 R [dB]", size: 7.5pt, angle: 90deg)
  // 电场源（高 Zw）：三条距离曲线，斜率 -20 dB/dec，随 d 平移
  for (k, dlab) in ((0, "0,1m"), (1, "1m"), (2, "10m")) {
    let off = 26 * k
    ln(u, (lx(100), ly(278 - off)), (lx(1e10), ly(74)), stroke: 1.2pt + rgb("#1f6fb2"))
    txt(u, lx(100) + 20 + k * 16, ly(278 - off) + 8, "$d = " + dlab + "$", size: 6pt)
  }
  // 平面波 377Ω：从 148 dB 缓降到 76
  curve(u, ((lx(100), ly(148)), (lx(1e4), ly(128)), (lx(1e6), ly(108)), (lx(1e8), ly(88)), (lx(1e10), ly(76))), stroke: 1.2pt + rgb("#1f6fb2"))
  txt(u, lx(100) + 14, ly(140), "R 代表平面波： $Z_W = 377 Omega$", size: 6.5pt)
  // 磁场源（低 Zw）：三条距离曲线，斜率 +20 dB/dec
  for (k, dlab) in ((0, "0,1m"), (1, "1m"), (2, "10m")) {
    let off = 22 * k
    ln(u, (lx(100), ly(12 - off * 0.2)), (lx(1e10), ly(74)), stroke: 1.2pt + rgb("#1f6fb2"))
    txt(u, lx(100) + 60 + k * 80, ly(26) - 8 - k * 2, "$d = " + dlab + "$", size: 6pt)
  }
  txt(u, lx(100) + 14, ly(64), "磁场源 R：低 $Z_W$", size: 6.5pt)
  // 近场/远场过渡区标注
  txt(u, lx(1e6), ly(212), "近场过渡区", size: 6pt)
  txt(u, lx(1e6) + 30, ly(226), "到远场@ $d = lambda \\/ (2 pi)$", size: 6pt)
  // 过渡箭头
  for x in (1e5, 1e7, 1e8) {
    arr(u, (lx(x), ly(206)), (lx(x), ly(150)), col: ink, t: 0.5pt, scale: 0.3)
  }
  // 左侧虚线弧（高/低 Zw 区域示意）
  draw.arc(P(u, 86, 112), start: 110deg, stop: 250deg, radius: 14 * u, stroke: 0.8pt + ink, dash: (3pt, 2pt))
})
