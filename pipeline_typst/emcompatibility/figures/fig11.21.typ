// 图 11.21 实际电感的阻抗-频率曲线（阻性/感性/容性自谐振）
#import "./_kit.typ": *
#fig(651, 374, 12.0, u => {
  let x0 = 44.0
  let y0 = 322.0
  let x1 = 640.0
  let y1 = 56.0
  let lx(f) = x0 + calc.log(f) / 7.0 * (x1 - x0)
  for i in range(0, 8) {
    let x = x0 + i * (x1 - x0) / 7.0
    ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#bdbdbd"))
    txt(u, x, y0 + 12, if i == 0 { "1" } else { "1" + "0" * i }, size: 6pt)
  }
  for i in range(0, 12) {
    let y = y1 + i * (y0 - y1) / 11.0
    ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#bdbdbd"))
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  txt(u, 340, y0 + 26, "频率/[赫兹]", size: 7pt)
  txt(u, 16, 190, "阻抗 $|Z|$ [$Omega$]", size: 7pt, angle: 90deg)
  // 曲线：R 平台 -> +20 dB/dec -> 谐振峰 -> -20 dB/dec
  let yR = 292.0
  ln(u, (x0, yR), (lx(100), yR), stroke: 1.2pt + blue)
  ln(u, (lx(100), yR), (lx(1e4), y1 + 36), stroke: 1.2pt + blue)
  ln(u, (lx(1e4), y1 + 36), (lx(2e4), y1 + 10), stroke: 1.2pt + blue)
  ln(u, (lx(2e4), y1 + 10), (lx(1e5), y1 + 76), stroke: 1.2pt + blue)
  ln(u, (lx(1e5), y1 + 76), (lx(1e6), y0 - 14), stroke: 1.2pt + blue)
  // 公式框
  rect(u, 492, 58, 590, 86, fill: white, stroke: 0.5pt + dgray)
  txt(u, 541, 72, "$f = 1 \\/ (2 pi sqrt(L C_p))$", size: 6.2pt)
  rect(u, 210, 236, 286, 262, fill: white, stroke: 0.5pt + dgray)
  txt(u, 248, 249, "$f = R_s \\/ (2 pi L)$", size: 6.2pt)
  // 标注
  txt(u, 60, 274, "$|Z| = R_s$", size: 6.5pt)
  txt(u, 60, 300, "0 dB/十倍频程", size: 5.8pt)
  txt(u, 330, 120, "+20 dB/十倍频程", size: 6.5pt)
  txt(u, 520, 120, "-20 dB/十倍频程", size: 6.5pt)
  // 区域
  txt(u, 155, 304, "电阻区", size: 6.2pt)
  txt(u, 320, 304, "感应区", size: 6.2pt)
  txt(u, 520, 304, "电容区", size: 6.2pt)
})
