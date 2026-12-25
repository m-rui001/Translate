// 图 15.7 RC 高通滤波器 1/2/3 阶的幅频与相频特性及对应 CR 电路
#import "./_kit.typ": *
#fig(616, 251, 12.5, u => {
  let cols = (rgb("#1f4e9c"), rgb("#d97706"), rgb("#7a7a7a"))
  // ---------- 左：Bode 图 ----------
  let ox = 26.0
  let oy = 224.0
  let x1 = 350.0
  let y1 = 34.0
  arr(u, (ox, oy), (x1, oy), t: 0.9pt)
  arr(u, (ox, oy), (ox, y1), t: 0.9pt)
  arr(u, (x1, oy), (x1, y1), t: 0.9pt)
  txt(u, 24, 24, "$|H(f)|$ [dB]", size: 7pt, anchor: "left")
  txt(u, x1 - 4, 24, "$angle H(f)$ [$degree$]", size: 7pt, anchor: "right")
  txt(u, 350, oy + 12, "$f$ [赫兹]", size: 7pt, anchor: "right")
  ln(u, (ox, 98), (x1, 98), stroke: 0.6pt + ink, dash: (4pt, 3pt))
  txt(u, 28, 92, "-3 dB", size: 6.5pt)
  // 幅频：从低频上升 20/40/60 dB/dec，转为 -3dB 平台
  for (k, col) in cols.enumerate() {
    let fc = 210.0 - k * 22
    let pts = range(0, 90).map(i => {
      let f = 5 + i * 4.0
      let db = -3.0 - 10.0 * calc.log(1 + calc.pow((fc * 0.75) / f, 2.0 * (k + 1))) / calc.log(10)
      (f, calc.min(oy - 4, 98 + (-db) * 0.72))
    })
    curve(u, pts, stroke: 1.2pt + col)
  }
  // 相频虚线（+45,+90 ... 0 平台）
  curve(u, ((ox + 2, 72), (140, 72), (210, 128), (280, 160), (x1 - 4, 160)), stroke: 0.8pt + rgb("#555555"), dash: (4pt, 2pt))
  curve(u, ((ox + 2, 58), (120, 58), (200, 138), (290, 172), (x1 - 4, 172)), stroke: 0.8pt + cols.at(0), dash: (4pt, 2pt))
  curve(u, ((ox + 2, 46), (100, 46), (180, 150), (270, 182), (x1 - 4, 184)), stroke: 0.8pt + cols.at(1), dash: (4pt, 2pt))
  txt(u, 108, 50, "三阶", size: 6.5pt)
  txt(u, 108, 64, "-60 dB/十倍频程", size: 6.5pt)
  txt(u, 162, 74, "二阶", size: 6.5pt)
  txt(u, 162, 88, "-40 dB/十倍频程", size: 6.5pt)
  txt(u, 218, 98, "一阶", size: 6.5pt)
  txt(u, 218, 112, "-20 dB/十倍频程", size: 6.5pt)
  // fc 标注
  for (x, lab) in ((158, "$f_(c1)$"), (192, "$f_(c2)$"), (228, "$f_(c3)$")) {
    ln(u, (x, 98), (x, oy - 16), stroke: 0.5pt + gray, dash: (3pt, 2pt))
    txt(u, x, oy + 12, lab, size: 6pt)
  }
  // 右轴相位标注
  for (y, lab) in ((72, "45"), (140, "0"), (160, "-45")) {
    txt(u, x1 + 4, y, lab, size: 5.5pt, anchor: "left")
  }

  // ---------- 右：CR 高通电路 ----------
  let cr(x0, y0, n) = {
    for k in range(0, n) {
      let x = x0 + k * 88
      // 电容 C 串联
      ln(u, (x, y0 - 26), (x + 10, y0 - 26), stroke: 0.9pt + ink)
      ln(u, (x + 10, y0 - 38), (x + 10, y0 - 14), stroke: 1.3pt + ink)
      ln(u, (x + 16, y0 - 38), (x + 16, y0 - 14), stroke: 1.3pt + ink)
      txt(u, x + 13, y0 - 46, "$C$", size: 7pt)
      ln(u, (x + 16, y0 - 26), (x + 32, y0 - 26), stroke: 0.9pt + ink)
      circ(u, x + 40, y0 - 26, 3, fill: ink)
      // 电阻到地
      ln(u, (x + 40, y0 - 26), (x + 40, y0 - 6), stroke: 0.9pt + ink)
      rect(u, x + 33, y0 - 6, x + 47, y0 + 16, fill: white, stroke: 0.9pt + ink)
      txt(u, x + 52, y0 + 6, "$R$", size: 7pt, anchor: "left")
      ln(u, (x + 40, y0 + 16), (x + 40, y0 + 26), stroke: 0.9pt + ink)
      ln(u, (x + 32, y0 + 26), (x + 48, y0 + 26), stroke: 1.0pt + ink)
      ln(u, (x + 36, y0 + 31), (x + 44, y0 + 31), stroke: 1.0pt + ink)
      ln(u, (x + 40, y0 - 26), (x + 78, y0 - 26), stroke: 0.9pt + ink)
    }
    txt(u, x0 - 4, y0 + 48, [$n=#n$], size: 7pt, anchor: "left")
  }
  ln(u, (374, 56), (410, 56), stroke: 0.9pt + ink)
  cr(374, 56, 1)
  ln(u, (374, 130), (410, 130), stroke: 0.9pt + ink)
  cr(374, 130, 2)
  ln(u, (374, 204), (410, 204), stroke: 0.9pt + ink)
  cr(374, 204, 3)
})
