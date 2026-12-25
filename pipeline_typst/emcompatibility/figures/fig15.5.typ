// 图 15.5 RC 低通滤波器 1/2/3 阶的幅频与相频特性（左）及对应 RC 梯形电路（右）
#import "./_kit.typ": *
#fig(686, 232, 12.5, u => {
  let cols = (rgb("#1f4e9c"), rgb("#d97706"), rgb("#7a7a7a"))
  // ---------- 左：Bode 图 ----------
  let ox = 26.0
  let oy = 204.0
  let x1 = 350.0
  let y1 = 26.0
  arr(u, (ox, oy), (x1, oy), t: 0.9pt)
  arr(u, (ox, oy), (ox, y1), t: 0.9pt)
  arr(u, (x1, oy), (x1, y1), t: 0.9pt)
  txt(u, 24, 18, "$|H(f)|$ [dB]", size: 7pt, anchor: "left")
  txt(u, x1 - 4, 18, "$angle H(f)$ [$degree$]", size: 7pt, anchor: "right")
  txt(u, 350, oy + 12, "$f$ [赫兹]", size: 7pt, anchor: "right")
  // 虚线基准
  ln(u, (ox, 86), (x1, 86), stroke: 0.6pt + ink, dash: (4pt, 3pt))
  txt(u, 28, 80, "-3 dB", size: 6.5pt)
  // 三条幅频曲线（从 -3dB 平台滚降 -20/-40/-60 dB/dec）
  for (k, col) in cols.enumerate() {
    let fc = 168.0 + k * 8
    let slope = 0.10 + k * 0.10
    let pts = range(0, 80).map(i => {
      let f = 5 + i * 4.4
      let db = -3.0 - 10.0 * calc.log(1 + calc.pow(f / fc * 2.6, 2.0 * (k + 1))) / calc.log(10)
      (f, calc.max(y1 + 4, 86 + (-db) * 0.72))
    })
    curve(u, pts, stroke: 1.2pt + col)
  }
  // 相频虚线（-45/-90/-180/-270 平台）
  let phase(cf, pdeg, col) = {
    let pts = range(0, 80).map(i => {
      let f = 5 + i * 4.4
      let ph = -90.0 * (cf + 1) / (1 + calc.pow((cf * 2.0) / (f / 100.0), 1))
      (f, 86 + ph * 0.38)
    })
    curve(u, pts, stroke: 0.8pt + col, dash: (4pt, 2pt))
  }
  txt(u, 230, 34, "$n=1$", size: 6.5pt)
  txt(u, 272, 50, "$n=2$", size: 6.5pt)
  txt(u, 320, 68, "$n=3$", size: 6.5pt)
  txt(u, 160, 46, "-20 dB/十倍频程", size: 5.5pt)
  txt(u, 206, 60, "-40 dB/十倍频程", size: 5.5pt)
  txt(u, 250, 78, "-60 dB/十倍频程", size: 5.5pt)
  // 右轴相位标注
  for (y, lab) in ((86, "-45"), (120, "-90"), (164, "-180"), (198, "-270")) {
    txt(u, x1 + 4, y, lab, size: 5.5pt, anchor: "left")
  }
  // fc 虚线
  for (x, lab) in ((164, "$f_(c3)$"), (200, "$f_(c2)$"), (236, "$f_(c1)$")) {
    ln(u, (x, 86), (x, oy), stroke: 0.5pt + gray, dash: (3pt, 2pt))
    txt(u, x, oy + 12, lab, size: 6pt)
  }

  // ---------- 右：RC 梯形电路 ----------
  let rc(x0, y0, n) = {
    // n 级：每级 R 串联 + C 并联到地
    for k in range(0, n) {
      let x = x0 + k * 78
      rect(u, x, y0 - 14, x + 34, y0 - 2, fill: white, stroke: 0.9pt + ink)
      txt(u, x + 17, y0 - 22, "$R$", size: 7pt)
      ln(u, (x + 34, y0 - 8), (x + 48, y0 - 8), stroke: 0.9pt + ink)
      // 节点
      circ(u, x + 52, y0 - 8, 3, fill: ink)
      ln(u, (x + 52, y0 - 8), (x + 52, y0 + 10), stroke: 0.9pt + ink)
      ln(u, (x + 42, y0 + 10), (x + 62, y0 + 10), stroke: 1.2pt + ink)
      ln(u, (x + 42, y0 + 15), (x + 62, y0 + 15), stroke: 1.2pt + ink)
      txt(u, x + 66, y0 + 12, "$C$", size: 7pt, anchor: "left")
      ln(u, (x + 52, y0 + 15), (x + 52, y0 + 26), stroke: 0.9pt + ink)
      ln(u, (x + 44, y0 + 26), (x + 60, y0 + 26), stroke: 1.0pt + ink)
      ln(u, (x + 48, y0 + 31), (x + 56, y0 + 31), stroke: 1.0pt + ink)
      ln(u, (x + 52, y0 - 8), (x + 78, y0 - 8), stroke: 0.9pt + ink)
    }
    txt(u, x0 - 2, y0 + 54, "$n=" + str(n) + "$", size: 7pt, anchor: "left")
  }
  // 实际标签用数学/blob: 直接写 content
  let rc2(x0, y0, n) = {
    for k in range(0, n) {
      let x = x0 + k * 86
      rect(u, x, y0 - 12, x + 34, y0, fill: white, stroke: 0.9pt + ink)
      txt(u, x + 17, y0 - 20, "$R$", size: 7pt)
      ln(u, (x + 34, y0 - 6), (x + 48, y0 - 6), stroke: 0.9pt + ink)
      circ(u, x + 52, y0 - 6, 3, fill: ink)
      ln(u, (x + 52, y0 - 6), (x + 52, y0 + 10), stroke: 0.9pt + ink)
      ln(u, (x + 43, y0 + 10), (x + 61, y0 + 10), stroke: 1.2pt + ink)
      ln(u, (x + 43, y0 + 15), (x + 61, y0 + 15), stroke: 1.2pt + ink)
      txt(u, x + 65, y0 + 12, "$C$", size: 7pt, anchor: "left")
      ln(u, (x + 52, y0 + 15), (x + 52, y0 + 24), stroke: 0.9pt + ink)
      ln(u, (x + 44, y0 + 24), (x + 60, y0 + 24), stroke: 1.0pt + ink)
      ln(u, (x + 48, y0 + 29), (x + 56, y0 + 29), stroke: 1.0pt + ink)
      ln(u, (x + 52, y0 - 6), (x + 84, y0 - 6), stroke: 0.9pt + ink)
    }
    txt(u, x0 + 2, y0 + 48, [$n=#n$], size: 7pt, anchor: "left")
  }
  ln(u, (376, 42), (420, 42), stroke: 0.9pt + ink)
  rc2(400, 42, 1)
  ln(u, (376, 110), (420, 110), stroke: 0.9pt + ink)
  rc2(400, 110, 2)
  ln(u, (376, 178), (400, 178), stroke: 0.9pt + ink)
  rc2(400, 178, 3)
})
