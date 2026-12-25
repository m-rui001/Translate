// 图 15.10 二阶低通滤波器：无源（被动）与有源（主动）实现对比（时域、Bode 图、电路）
#import "./_kit.typ": *
#fig(686, 277, 12.5, u => {
  let bc = rgb("#1f4e9c")
  let grayc = rgb("#555555")
  // ---------- 时域（左） ----------
  let x0 = 54.0
  let y0 = 226.0
  let x1 = 238.0
  let y1 = 36.0
  txt(u, 146, 16, "无源二阶低通", size: 6pt)
  txt(u, 146, 27, "有源二阶低通", size: 6pt, fill: bc)
  for i in range(0, 14) {
    let y = y1 + i * (y0 - y1) / 13.0
    ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#c8c8c8"))
    txt(u, x0 - 4, y, str(calc.round((1.3 - i * 0.1) * 10) / 10) + "V", size: 4.2pt, anchor: "right")
  }
  for (i, lab) in ((0, "0us"), (1, "20us"), (2, "40us"), (3, "60us"), (4, "80us"), (5, "100us")) {
    let x = x0 + i * (x1 - x0) / 5.0
    ln(u, (x, y1), (x, y0), stroke: 0.3pt + rgb("#c8c8c8"))
    txt(u, x, y0 + 9, lab, size: 4.2pt)
  }
  ln(u, (x0, y1), (x0, y0), stroke: 0.7pt + ink)
  ln(u, (x0, y0), (x1, y0), stroke: 0.7pt + ink)
  // 被动：过冲大
  curve(u, ((x0, y0), (x0 + 12, y1 + 34), (x0 + 20, y1 + 12), (x0 + 32, y1 + 34), (x0 + 48, y1 + 62), (x0 + 68, y1 + 60), (x0 + 90, y1 + 74), (x0 + 120, y1 + 76), (x1, y1 + 76)), stroke: 1.0pt + grayc)
  // 主动：平滑
  curve(u, ((x0, y0), (x0 + 10, y1 + 60), (x0 + 24, y1 + 80), (x0 + 50, y1 + 82), (x0 + 90, y1 + 82), (x1, y1 + 82)), stroke: 1.1pt + bc)

  // ---------- Bode 图（中） ----------
  let bx0 = 300.0
  let by0 = 226.0
  let bx1 = 462.0
  let by1 = 36.0
  txt(u, 381, 16, "无源二阶低通", size: 6pt)
  txt(u, 381, 27, "有源二阶低通", size: 6pt, fill: bc)
  for i in range(0, 12) {
    let y = by1 + i * (by0 - by1) / 11.0
    ln(u, (bx0, y), (bx1, y), stroke: 0.3pt + rgb("#c8c8c8"))
    let db = 40 - i * 20
    txt(u, bx0 - 4, y, (if db >= 0 { "+" } else { "" }) + str(db) + " dB", size: 4pt, anchor: "right")
    txt(u, bx1 + 4, y, str(180 - i * 60) + "d", size: 4pt, anchor: "left")
  }
  for (i, lab) in ((0, "1 kHz"), (1, "10 kHz"), (2, "1 MHz"), (3, "100 MHz"), (4, "10 GHz")) {
    let x = bx0 + i * (bx1 - bx0) / 4.0
    ln(u, (x, by1), (x, by0), stroke: 0.3pt + rgb("#c8c8c8"))
    txt(u, x, by0 + 9, lab, size: 3.6pt)
  }
  ln(u, (bx0, by1), (bx0, by0), stroke: 0.7pt + ink)
  ln(u, (bx0, by0), (bx1, by0), stroke: 0.7pt + ink)
  // 幅频：被动双极点滚降 -40dB/dec；主动稍缓
  curve(u, ((bx0, by1 + 14), (bx0 + 34, by1 + 16), (bx0 + 50, by1 + 28), (bx0 + 70, by1 + 62), (bx0 + 95, by1 + 118), (bx0 + 115, by1 + 162), (bx1, by1 + 176)), stroke: 1.0pt + grayc)
  curve(u, ((bx0, by1 + 14), (bx0 + 40, by1 + 16), (bx0 + 60, by1 + 30), (bx0 + 82, by1 + 64), (bx0 + 108, by1 + 112), (bx0 + 128, by1 + 150), (bx1, by1 + 164)), stroke: 1.1pt + bc)
  // 相频虚线
  curve(u, ((bx0, by1 + 100), (bx0 + 30, by1 + 106), (bx0 + 56, by1 + 132), (bx0 + 80, by1 + 166), (bx1, by1 + 174)), stroke: 0.8pt + grayc, dash: (3pt, 2pt))
  curve(u, ((bx0, by1 + 100), (bx0 + 30, by1 + 104), (bx0 + 60, by1 + 124), (bx0 + 86, by1 + 150), (bx1, by1 + 162)), stroke: 0.8pt + bc, dash: (3pt, 2pt))

  // ---------- 右侧电路 ----------
  // 被动二阶 LP：R1-R2-C1/C2
  txt(u, 540, 26, "无源二阶低通滤波器", size: 5pt)
  let py = 62.0
  txt(u, 476, py, "$V_\"in\"$", size: 5pt)
  ln(u, (490, py), (506, py), stroke: 0.7pt + ink)
  // R1 折线
  pl(u, ((506, py - 5), (513, py), (506, py + 5), (499, py)), stroke: 0.7pt + ink)
  txt(u, 506, py - 12, "R1", size: 4.5pt)
  txt(u, 506, py - 20, "1 kΩ", size: 4pt)
  ln(u, (513, py), (534, py), stroke: 0.7pt + ink)
  // C1 到地
  ln(u, (524, py), (524, py + 14), stroke: 0.7pt + ink)
  ln(u, (518, py + 14), (530, py + 14), stroke: 1.0pt + ink)
  ln(u, (518, py + 18), (530, py + 18), stroke: 1.0pt + ink)
  ln(u, (524, py + 18), (524, py + 26), stroke: 0.7pt + ink)
  txt(u, 512, py + 12, "C1", size: 4pt, anchor: "right")
  txt(u, 512, py + 20, "0.001 µF", size: 3.6pt, anchor: "right")
  // R2
  pl(u, ((550, py - 5), (557, py), (550, py + 5), (543, py)), stroke: 0.7pt + ink)
  txt(u, 550, py - 12, "R2", size: 4.5pt)
  txt(u, 550, py - 20, "1 kΩ", size: 4pt)
  ln(u, (534, py), (543, py), stroke: 0.7pt + ink)
  ln(u, (557, py), (580, py), stroke: 0.7pt + ink)
  // C2 到地
  ln(u, (570, py), (570, py + 14), stroke: 0.7pt + ink)
  ln(u, (564, py + 14), (576, py + 14), stroke: 1.0pt + ink)
  ln(u, (564, py + 18), (576, py + 18), stroke: 1.0pt + ink)
  ln(u, (570, py + 18), (570, py + 26), stroke: 0.7pt + ink)
  txt(u, 580, py + 12, "C2", size: 4pt)
  txt(u, 580, py + 20, "0.001 µF", size: 3.6pt)
  txt(u, 606, py, "无源二阶低通", size: 4.5pt, anchor: "left")
  ln(u, (580, py), (592, py), stroke: 0.7pt + ink)
  ln(u, (592, py), (592, py - 14), stroke: 0.7pt + ink)
  pl(u, ((592, py - 14), (598, py - 20), (592, py - 26), (586, py - 20)), stroke: 0.7pt + ink)
  // 地/接地符号
  ln(u, (476, py + 26), (592, py + 26), stroke: 0.7pt + ink)
  ln(u, (476, py + 26), (476, py + 44), stroke: 0.7pt + ink)
  pl(u, ((476, py + 44), (470, py + 50), (464, py + 44)), close: true, stroke: 0.7pt + ink)

  // 主动二阶 LP：运放
  txt(u, 540, 112, "有源二阶低通滤波器", size: 5pt)
  let ay = 180.0
  txt(u, 476, ay, "$V_\"in\"$", size: 5pt)
  ln(u, (490, ay), (510, ay), stroke: 0.7pt + ink)
  pl(u, ((510, ay - 5), (517, ay), (510, ay + 5), (503, ay)), stroke: 0.7pt + ink)
  txt(u, 498, ay - 12, "R4", size: 4.5pt)
  txt(u, 498, ay - 20, "5.26 kΩ", size: 3.6pt)
  ln(u, (517, ay), (536, ay), stroke: 0.7pt + ink)
  pl(u, ((542, ay - 5), (549, ay), (542, ay + 5), (535, ay)), stroke: 0.7pt + ink)
  txt(u, 550, ay - 12, "R3", size: 4.5pt)
  txt(u, 550, ay - 20, "18.9 kΩ", size: 3.6pt)
  ln(u, (549, ay), (560, ay), stroke: 0.7pt + ink)
  // 运放三角
  pl(u, ((560, ay - 16), (560, ay + 16), (586, ay)), close: true, fill: white, stroke: 0.8pt + ink)
  txt(u, 568, ay - 8, "-", size: 5pt)
  txt(u, 568, ay + 8, "+", size: 5pt)
  // 反馈 C4/R3
  ln(u, (560, ay - 8), (546, ay - 8), stroke: 0.7pt + ink)
  ln(u, (546, ay - 8), (546, ay - 28), stroke: 0.7pt + ink)
  ln(u, (534, ay - 28), (546, ay - 28), stroke: 1.0pt + ink)
  ln(u, (534, ay - 32), (546, ay - 32), stroke: 1.0pt + ink)
  txt(u, 528, ay - 42, "C4", size: 4pt, anchor: "right")
  txt(u, 528, ay - 34, "0.001 µF", size: 3.4pt, anchor: "right")
  ln(u, (534, ay - 30), (524, ay - 30), stroke: 0.7pt + ink)
  ln(u, (524, ay - 30), (524, ay), stroke: 0.7pt + ink)
  // 输出反馈
  ln(u, (586, ay), (600, ay), stroke: 0.7pt + ink)
  txt(u, 606, ay, "有源二阶低通", size: 4.5pt, anchor: "left")
  ln(u, (600, ay), (600, ay - 52), stroke: 0.7pt + ink)
  ln(u, (600, ay - 52), (546, ay - 52), stroke: 0.7pt + ink)
  ln(u, (546, ay - 52), (546, ay - 32), stroke: 0.7pt + ink)
  // C3 到地
  ln(u, (542, ay), (542, ay + 14), stroke: 0.7pt + ink)
  ln(u, (536, ay + 14), (548, ay + 14), stroke: 1.0pt + ink)
  ln(u, (536, ay + 18), (548, ay + 18), stroke: 1.0pt + ink)
  ln(u, (542, ay + 18), (542, ay + 26), stroke: 0.7pt + ink)
  txt(u, 530, ay + 10, "C3", size: 4pt, anchor: "right")
  txt(u, 530, ay + 20, "100 pF", size: 3.6pt, anchor: "right")
  // 地
  ln(u, (476, ay + 26), (542, ay + 26), stroke: 0.7pt + ink)
  ln(u, (476, ay + 26), (476, ay + 44), stroke: 0.7pt + ink)
  pl(u, ((476, ay + 44), (470, ay + 50), (464, ay + 44)), close: true, stroke: 0.7pt + ink)
  // 电源引脚
  ln(u, (570, ay - 14), (570, ay - 24), stroke: 0.7pt + ink)
  txt(u, 579, ay - 30, "U1", size: 4pt)
})
