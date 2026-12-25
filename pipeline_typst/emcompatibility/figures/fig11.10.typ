// 图 11.10 实际元件 |Z| 随频率的三段区域（阻性/感性/容性）
// 上：有寄生电容的完整阻抗；下：无寄生电容（仅 LS 与 Cp 两者之一）
#import "./_kit.typ": *
#fig(653, 812, 12.0, u => {
  let plot = (x0, y0, x1, y1, top: true) => {
    // 对数坐标轴：f 1..10^7 Hz；|Z| 1..100 kΩ（纵轴无具体刻度，按十倍频网格）
    let lx(f) = x0 + (calc.log(f)) / 7.0 * (x1 - x0)
    // 网格：每一个十倍频
    for i in range(0, 8) {
      let x = x0 + i * (x1 - x0) / 7.0
      ln(u, (x, y1), (x, y0), stroke: 0.35pt + rgb("#c9c9c9"))
      txt(u, x, y0 + 12, if i == 0 { "1" } else { "1" + "0" * i }, size: 5.5pt)
    }
    for i in range(0, 7) {
      let y = y1 + i * (y0 - y1) / 6.0
      ln(u, (x0, y), (x1, y), stroke: 0.35pt + rgb("#c9c9c9"))
    }
    rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
    txt(u, (x0 + x1) / 2, y0 + 26, "频率[赫兹]", size: 6.5pt)
    txt(u, x0 - 10, (y0 + y1) / 2, "阻抗 $|Z|$ [$Omega$]", size: 6.5pt, angle: 90deg)
    // 区域文字
    let yb = y0 - 10
    txt(u, (lx(1) + lx(1e4)) / 2, yb, "电阻区", size: 5.5pt)
    if top {
      txt(u, (lx(1e4) + lx(1e5)) / 2, yb, "感应区", size: 5.5pt)
      txt(u, (lx(1e5) + lx(1e7)) / 2, yb, "电容区", size: 5.5pt)
    } else {
      txt(u, (lx(1e4) + lx(1e7)) / 2, yb, "电容区", size: 5.5pt)
    }
    // 基准 y 位置：R 平台与 100k 峰顶
    let yR = y1 + 0.50 * (y0 - y1)
    let yPk = y1 + 0.10 * (y0 - y1)
    txt(u, x0 - 20, yR - 12, "$|Z| = R$", size: 5.5pt, anchor: "left")
    txt(u, x0 + 20, yR - 12, "0 dB/十倍频程", size: 5.3pt, anchor: "left")
    // 平台段
    ln(u, (x0, yR), (lx(1e4), yR), stroke: 1.1pt + blue)
    // 感性上升段 / 下降段
    if top {
      ln(u, (lx(1e4), yR), (lx(1e5), yPk), stroke: 1.1pt + blue)
      ln(u, (lx(1e5), yPk), (lx(1e7), yR + 0.12 * (y0 - y1)), stroke: 1.1pt + blue)
      txt(u, lx(1e4) + 42, yR - 44, "f = $R \\/ (2 pi L_s)$", size: 5.5pt)
      txt(u, lx(1e5) - 40, yPk - 22, "f = $1 \\/ (2 pi sqrt(L_s C_p))$", size: 5.5pt)
      txt(u, lx(1e5) + 44, yR - 62, "+20 dB/十倍频程", size: 5.3pt, angle: -45deg)
      txt(u, lx(1e6) + 22, yR + 30, "-20 dB/十倍频程", size: 5.3pt, angle: 45deg)
    } else {
      ln(u, (lx(1e4), yR), (lx(1e6), yPk), stroke: 1.1pt + blue)
      ln(u, (lx(1e6), yPk), (lx(1e7), yR + 0.10 * (y0 - y1)), stroke: 1.1pt + blue)
      txt(u, lx(1e4) - 42, yR - 48, "f = $1 \\/ (2 pi sqrt(L_s C_p))$", size: 5.5pt)
      txt(u, lx(1e6) + 20, yR - 42, "f = $R \\/ (2 pi L_s)$", size: 5.5pt)
      txt(u, lx(1e5) + 40, yR + 24, "-20 dB/十倍频程", size: 5.3pt, angle: 45deg)
    }
  }
  plot(86, 330, 440, 44, top: true)
  plot(86, 690, 440, 404, top: false)
})
