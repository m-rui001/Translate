// 图 15.4 二阶低通滤波器的频域响应（Bode 图）：幅频与相频
#import "./_kit.typ": *
#fig(594, 269, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // ---------- 左：Bode 图 ----------
  let x0 = 44.0
  let y0 = 232.0
  let x1 = 326.0
  let y1 = 32.0
  // x 轴对数 1kHz..1GHz
  let lx(f) = x0 + (calc.log(f) - calc.log(1e3)) / 6.0 * (x1 - x0)
  let ly(dbc) = y0 - (dbc + 220) / 240.0 * (y0 - y1)
  txt(u, 186, 8, "LC 二阶低通", size: 6pt)
  txt(u, 186, 23, "CL 二阶低通", size: 6pt, fill: bc)
  for (i, lab) in ((0, "1 kHz"), (1, "100 kHz"), (2, "10 MHz"), (3, "1 GHz")) {
    let x = lx(calc.pow(10, 3 + i * 2))
    ln(u, (x, y1), (x, y0), stroke: 0.4pt + rgb("#9a9a9a"), dash: (2pt, 2pt))
    txt(u, x, y0 + 10, lab, size: 5pt)
  }
  for (i, lab) in ((0, "20 dB"), (1, "0 dB"), (2, "-20 dB"), (3, "-40 dB"), (4, "-60 dB"), (5, "-80 dB"), (6, "-100 dB"), (7, "-120 dB"), (8, "-140 dB"), (9, "-160 dB"), (10, "-180 dB"), (11, "-200 dB"), (12, "-220 dB")) {
    let y = y0 - i * (y0 - y1) / 12.0
    ln(u, (x0, y), (x1, y), stroke: 0.4pt + rgb("#9a9a9a"), dash: (2pt, 2pt))
    txt(u, x0 - 5, y, lab, size: 4.6pt, anchor: "right")
  }
  ln(u, (x0, y1), (x0, y0), stroke: 0.7pt + ink)
  ln(u, (x0, y0), (x1, y0), stroke: 0.7pt + ink)
  // 幅频：蓝色 CL（缓降）；灰色 LC（在 ~30kHz 后急降 -40dB/dec）
  curve(u, ((lx(1e3), ly(0)), (lx(3e4), ly(0)), (lx(1e5), ly(-20)), (lx(1e6), ly(-60)), (lx(1e7), ly(-100)), (lx(1e8), ly(-120)), (lx(1e9), ly(-140))), stroke: 1.2pt + bc)
  curve(u, ((lx(1e3), ly(0)), (lx(2e4), ly(0)), (lx(4e4), ly(-10)), (lx(1e5), ly(-40)), (lx(1e6), ly(-80)), (lx(1e7), ly(-120)), (lx(1e8), ly(-160)), (lx(1e9), ly(-200))), stroke: 1.2pt + rgb("#555555"))
  // 相频（右轴 -200..40）
  txt(u, 328, 30, "", size: 5pt)
  for (i, lab) in ((0, "40°"), (1, "20°"), (2, "0°"), (3, "-20°"), (4, "-40°"), (5, "-60°"), (6, "-80°"), (7, "-100°"), (8, "-120°"), (9, "-140°"), (10, "-160°"), (11, "-180°"), (12, "-200°")) {
    let y = y0 - i * (y0 - y1) / 12.0
    txt(u, x1 + 4, y, lab, size: 4.4pt, anchor: "left")
  }
  // 相频虚线
  curve(u, ((lx(1e3), y0 - 1.2 * (y0 - y1) / 12.0), (lx(1e4), y0 - 2.0 * (y0 - y1) / 12.0), (lx(1e5), ly(-80)), (lx(1e6), ly(-140)), (lx(1e7), ly(-180)), (lx(1e9), ly(-220))), stroke: 0.7pt + gray, dash: (4pt, 2pt))
  curve(u, ((lx(1e3), y0 - 0.6 * (y0 - y1) / 12.0), (lx(3e4), y0 - 1.2 * (y0 - y1) / 12.0), (lx(1e5), ly(-70)), (lx(1e6), ly(-130)), (lx(1e7), ly(-180)), (lx(1e9), ly(-220))), stroke: 0.7pt + bc, dash: (4pt, 2pt))

  // ---------- 右：电路 ----------
  let filter(y, isCL) = {
    txt(u, 362, y, "输入 $V_\"in\"$", size: 5pt)
    ln(u, (374, y), (384, y), stroke: 0.7pt + ink)
    pl(u, ((384, y - 4), (390, y), (384, y + 4), (378, y)), stroke: 0.7pt + ink)
    ln(u, (390, y), (396, y), stroke: 0.7pt + ink)
    ln(u, (396, y), (396, y + 14), stroke: 0.7pt + ink)
    ln(u, (388, y + 14), (404, y + 14), stroke: 1.0pt + ink)
    ln(u, (388, y + 18), (404, y + 18), stroke: 1.0pt + ink)
    ln(u, (396, y + 18), (396, y + 26), stroke: 0.7pt + ink)
    pl(u, ((388, y + 26), (404, y + 26), (396, y + 34)), close: true, stroke: 0.7pt + ink)
    txt(u, 406, y + 12, if isCL { "$C_2$" } else { "$C_3$" }, size: 4.5pt, anchor: "left")
    ln(u, (396, y), (406, y), stroke: 0.7pt + ink)
    rect(u, 406, y - 7, 440, y + 7, fill: ink, stroke: 0.5pt + ink)
    txt(u, 423, y - 13, if isCL { "$L_2$" } else { "$L_1$" }, size: 4.5pt)
    ln(u, (440, y), (456, y), stroke: 0.7pt + ink)
    txt(u, 452, y - 12, if isCL { "CL 二阶低通" } else { "LC 二阶低通" }, size: 4.5pt)
    ln(u, (456, y), (456, y - 12), stroke: 0.7pt + ink)
    ln(u, (530, y), (530, y - 14), stroke: 0.7pt + ink)
    pl(u, ((530, y - 14), (537, y - 20), (530, y - 26), (523, y - 20)), stroke: 0.7pt + ink)
    txt(u, 530, y + 8, if isCL { "$R_2$" } else { "$R_1$" }, size: 4.5pt)
    txt(u, 530, y + 15, "1 MΩ", size: 4.5pt)
    rect(u, 388, y - 28, 452, y + 38, fill: none, stroke: 0.7pt + ink)
    ln(u, (396, y + 38), (396, y + 46), stroke: 0.7pt + ink)
    ln(u, (456, y + 38), (456, y + 46), stroke: 0.7pt + ink)
    ln(u, (396, y + 46), (374, y + 46), stroke: 0.7pt + ink)
    pl(u, ((374, y + 46), (368, y + 52), (362, y + 46)), close: true, stroke: 0.7pt + ink)
    txt(u, 420, y - 34, if isCL { "CL 滤波器" } else { "LC 滤波器" }, size: 5pt)
  }
  filter(82, true)
  filter(188, false)
})
