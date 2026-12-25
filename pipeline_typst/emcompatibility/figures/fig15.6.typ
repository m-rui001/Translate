// 图 15.6 一阶、二阶、三阶低通滤波器（C-L/CL/LC 拓扑）的 Bode 图、阶跃响应与电路
#import "./_kit.typ": *
#fig(696, 813, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 每行：左 Bode 图；中 阶跃响应；右 两套电路
  let row(y0, order) = {
    // ---- Bode 图 ----
    let x0 = 94.0
    let y1 = y0 + 12
    let yb = y0 + 150
    // 网格
    for i in range(0, 5) {
      ln(u, (x0 + i * 34, y1), (x0 + i * 34, yb), stroke: 0.3pt + rgb("#c8c8c8"))
    }
    for (i, lab) in ((0, "20 dB"), (1, "0 dB"), (2, "-20 dB"), (3, "-40 dB"), (4, "-60 dB"), (5, "-80 dB"), (6, "-100 dB"), (7, "-120 dB"), (8, "-140 dB"), (9, "-160 dB"), (10, "-180 dB"), (11, "-200 dB"), (12, "-220 dB")) {
      let y = y1 + i * (yb - y1) / 12.0
      ln(u, (x0, y), (x0 + 136, y), stroke: 0.3pt + rgb("#c8c8c8"))
      txt(u, x0 - 4, y, lab, size: 4.2pt, anchor: "right")
    }
    txt(u, x0 + 68, y0 + 4, if order == 1 { "一阶 C 低通" } else if order == 2 { "二阶 LC 低通" } else { "三阶 LC 低通" }, size: 5pt)
    // 幅频/相频曲线
    let xf(f) = x0 + (calc.log(f) - calc.log(1e3)) / 6.0 * 136.0
    let yv(db) = y1 + (20 - db) / 240.0 * (yb - y1)
    curve(u, ((xf(1e3), yv(0)), (xf(1e4), yv(0)), (xf(3e4), yv(-3)), (xf(1e5), yv(-20)), (xf(1e6), yv(if order == 1 { -40 } else if order == 2 { -60 } else { -80 })), (xf(1e7), yv(if order == 1 { -60 } else if order == 2 { -100 } else { -130 })), (xf(1e8), yv(if order == 1 { -80 } else if order == 2 { -140 } else { -180 })), (xf(1e9), yv(if order == 1 { -100 } else if order == 2 { -180 } else { -220 }))), stroke: 0.9pt + rgb("#555555"))
    curve(u, ((xf(1e3), yv(0)), (xf(1e4), yv(0)), (xf(2e4), yv(-2)), (xf(1e5), yv(-16)), (xf(1e6), yv(if order == 1 { -34 } else if order == 2 { -52 } else { -70 })), (xf(1e7), yv(if order == 1 { -54 } else if order == 2 { -92 } else { -118 })), (xf(1e8), yv(if order == 1 { -74 } else if order == 2 { -132 } else { -170 })), (xf(1e9), yv(if order == 1 { -94 } else if order == 2 { -172 } else { -210 }))), stroke: 0.9pt + bc)
    curve(u, ((xf(1e3), y0 + 70), (xf(1e4), y0 + 74), (xf(3e4), y0 + 90), (xf(1e5), y0 + 120), (xf(1e6), yb)), stroke: 0.7pt + bc, dash: (3pt, 2pt))
    curve(u, ((xf(1e3), y0 + 82), (xf(1e4), y0 + 86), (xf(3e4), y0 + 96), (xf(1e5), y0 + 108), (xf(1e6), yb)), stroke: 0.7pt + rgb("#555555"), dash: (3pt, 2pt))
    for (i, lab) in ((0, "1 kHz"), (1, "100 kHz"), (2, "10 MHz"), (3, "1 GHz")) {
      txt(u, x0 + i * 34, yb + 8, lab, size: 3.6pt)
    }
    // ---- 阶跃响应 ----
    let sx0 = 270.0
    let sy1 = y0 + 12
    let sy0 = y0 + 150
    for (i, lab) in ((0, "1.1V"), (1, "1.0V"), (2, "0.9V"), (3, "0.8V"), (4, "0.7V"), (5, "0.6V"), (6, "0.5V"), (7, "0.4V"), (8, "0.3V"), (9, "0.2V"), (10, "0.1V"), (11, "0.0V")) {
      let y = sy1 + i * (sy0 - sy1) / 11.0
      ln(u, (sx0, y), (sx0 + 130, y), stroke: 0.3pt + rgb("#c8c8c8"))
      txt(u, sx0 - 4, y, lab, size: 3.6pt, anchor: "right")
    }
    for (i, lab) in ((0, "0s"), (1, "20us"), (2, "40us"), (3, "60us"), (4, "80us"), (5, "100us")) {
      let x = sx0 + i * 26
      ln(u, (x, sy1), (x, sy0), stroke: 0.3pt + rgb("#c8c8c8"))
      txt(u, x, sy0 + 8, lab, size: 3.6pt)
    }
    txt(u, sx0 + 65, y0 + 4, if order == 1 { "一阶 C 低通" } else if order == 2 { "二阶 LC 低通" } else { "三阶 LC 低通" }, size: 4.6pt)
    curve(u, ((sx0, sy0), (sx0 + 10, sy1 + 20), (sx0 + 22, sy1 + 8), (sx0 + 40, sy1 + 6), (sx0 + 80, sy1 + 6), (sx0 + 130, sy1 + 6)), stroke: 0.9pt + bc)
    // ---- 电路 ----
    let cx = 424.0
    // 上行：1/2/3阶 CL 或 C 拓扑
    rect(u, cx + 30, y0 + 22, cx + 120, y0 + 82, fill: none, stroke: 0.7pt + ink)
    txt(u, cx + 70, y0 + 8, if order == 1 { "C 低通滤波器" } else if order == 2 { "CL 滤波器" } else { "CL 滤波器" }, size: 4.6pt)
    txt(u, cx + 4, y0 + 52, "$V_\"in\"$", size: 4.5pt)
    ln(u, (cx + 18, y0 + 50), (cx + 30, y0 + 50), stroke: 0.7pt + ink)
    // Rs
    pl(u, ((cx + 30, y0 + 44), (cx + 36, y0 + 50), (cx + 30, y0 + 56), (cx + 24, y0 + 50)), stroke: 0.7pt + ink)
    txt(u, cx + 30, y0 + 34, "R1 / R3 / R5", size: 3.8pt)
    ln(u, (cx + 36, y0 + 50), (cx + 44, y0 + 50), stroke: 0.7pt + ink)
    // 电容到地
    ln(u, (cx + 44, y0 + 50), (cx + 44, y0 + 62), stroke: 0.7pt + ink)
    ln(u, (cx + 38, y0 + 62), (cx + 50, y0 + 62), stroke: 1.0pt + ink)
    ln(u, (cx + 38, y0 + 66), (cx + 50, y0 + 66), stroke: 1.0pt + ink)
    ln(u, (cx + 44, y0 + 66), (cx + 44, y0 + 74), stroke: 0.7pt + ink)
    txt(u, cx + 52, y0 + 64, if order == 1 { "C1" } else { "C2" }, size: 4pt, anchor: "left")
    // 电感（若 order>1）
    if order > 1 {
      ln(u, (cx + 44, y0 + 50), (cx + 54, y0 + 50), stroke: 0.7pt + ink)
      rect(u, cx + 54, y0 + 44, cx + 84, y0 + 56, fill: ink, stroke: 0.4pt + ink)
      txt(u, cx + 69, y0 + 38, if order == 2 { "L2" } else { "L1" }, size: 4pt)
      ln(u, (cx + 84, y0 + 50), (cx + 100, y0 + 50), stroke: 0.7pt + ink)
    }
    // 负载
    ln(u, (cx + 100, y0 + 50), (cx + 118, y0 + 50), stroke: 0.7pt + ink)
    ln(u, (cx + 118, y0 + 50), (cx + 118, y0 + 56), stroke: 0.7pt + ink)
    pl(u, ((cx + 118, y0 + 56), (cx + 124, y0 + 62), (cx + 118, y0 + 68), (cx + 112, y0 + 62)), stroke: 0.7pt + ink)
    txt(u, cx + 128, y0 + 52, "R3 / R1", size: 4pt, anchor: "left")
    txt(u, cx + 128, y0 + 62, "1 MΩ", size: 4pt, anchor: "left")
    // 下行 LC 拓扑
    ln(u, (cx + 4, y0 + 118), (cx + 30, y0 + 118), stroke: 0.7pt + ink)
    txt(u, cx + 4, y0 + 112, "$V_\"in\"$", size: 4.5pt)
    pl(u, ((cx + 24, y0 + 112), (cx + 30, y0 + 118), (cx + 24, y0 + 124), (cx + 18, y0 + 118)), stroke: 0.7pt + ink)
    ln(u, (cx + 30, y0 + 118), (cx + 42, y0 + 118), stroke: 0.7pt + ink)
    rect(u, cx + 42, y0 + 112, cx + 70, y0 + 124, fill: ink, stroke: 0.4pt + ink)
    txt(u, cx + 56, y0 + 106, if order == 1 { "L1" } else if order == 2 { "L1" } else { "L1/L2" }, size: 4pt)
    ln(u, (cx + 70, y0 + 118), (cx + 82, y0 + 118), stroke: 0.7pt + ink)
    ln(u, (cx + 82, y0 + 118), (cx + 82, y0 + 128), stroke: 0.7pt + ink)
    ln(u, (cx + 76, y0 + 128), (cx + 88, y0 + 128), stroke: 1.0pt + ink)
    ln(u, (cx + 76, y0 + 132), (cx + 88, y0 + 132), stroke: 1.0pt + ink)
    ln(u, (cx + 82, y0 + 132), (cx + 82, y0 + 140), stroke: 0.7pt + ink)
    txt(u, cx + 90, y0 + 130, if order == 1 { "C1" } else if order == 2 { "C3" } else { "C3" }, size: 4pt, anchor: "left")
    ln(u, (cx + 82, y0 + 118), (cx + 100, y0 + 118), stroke: 0.7pt + ink)
    ln(u, (cx + 100, y0 + 118), (cx + 100, y0 + 124), stroke: 0.7pt + ink)
    pl(u, ((cx + 100, y0 + 124), (cx + 106, y0 + 130), (cx + 100, y0 + 136), (cx + 94, y0 + 130)), stroke: 0.7pt + ink)
    txt(u, cx + 112, y0 + 120, "R6 / R2", size: 4pt, anchor: "left")
    txt(u, cx + 112, y0 + 130, "1 MΩ", size: 4pt, anchor: "left")
    txt(u, cx + 70, y0 + 94, if order == 1 { "C 低通滤波器" } else if order == 2 { "LC 滤波器" } else { "LC 滤波器" }, size: 4.6pt)
    rect(u, cx + 30, y0 + 92, cx + 100, y0 + 146, fill: none, stroke: 0.7pt + ink)
  }
  row(6, 1)
  row(274, 2)
  row(542, 3)
})
