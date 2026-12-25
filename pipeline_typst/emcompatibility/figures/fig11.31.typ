// 图 11.31 SMT 铁氧体磁珠尺寸图与阻抗-频率特性（Z、XL、R）
#import "./_kit.typ": *
#fig(648, 405, 12.5, u => {
  // ---------- 尺寸图 ----------
  // 俯视（矩形 + 两端电极）
  rect(u, 44, 46, 104, 72, fill: white, stroke: 0.8pt + ink)
  rect(u, 44, 46, 54, 72, fill: rgb("#c8c8c8"), stroke: 0.5pt + ink)
  rect(u, 94, 46, 104, 72, fill: rgb("#c8c8c8"), stroke: 0.5pt + ink)
  // 斜线填充
  for i in range(0, 6) {
    ln(u, (44 + i * 2, 46 + i * 4.5), (48 + i * 2, 46 + i * 4.5), stroke: 0.4pt + dgray)
    ln(u, (94 + i * 2, 46 + i * 4.5), (98 + i * 2, 46 + i * 4.5), stroke: 0.4pt + dgray)
  }
  ln(u, (44, 30), (104, 30), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  ln(u, (44, 36), (44, 46), stroke: 0.4pt + ink)
  ln(u, (104, 36), (104, 46), stroke: 0.4pt + ink)
  txt(u, 74, 20, "1.0 ±0.05", size: 6pt)
  // 侧视（高）
  rect(u, 146, 46, 172, 72, fill: white, stroke: 0.8pt + ink)
  rect(u, 146, 46, 172, 72, fill: rgb("#d8d8d8"), stroke: 0.4pt + ink)
  ln(u, (138, 46), (138, 72), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 130, 58, "0.5 ±0.05", size: 6pt, angle: 90deg)
  // 另一视角（两端电极宽 0.2±0.05）
  rect(u, 44, 112, 104, 138, fill: white, stroke: 0.8pt + ink)
  rect(u, 44, 112, 54, 138, fill: rgb("#555555"), stroke: 0.5pt + ink)
  rect(u, 94, 112, 104, 138, fill: rgb("#555555"), stroke: 0.5pt + ink)
  ln(u, (126, 112), (126, 138), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 144, 124, "0.2 ±0.05", size: 6pt, angle: 90deg)
  // 文字
  txt(u, 160, 178, "WE-TMSB SMT EMI 抑制", size: 6.5pt, weight: "bold")
  txt(u, 160, 192, "铁氧体磁珠 74269244182", size: 6.5pt, weight: "bold")
  // 底部立体图
  let bx = 96.0
  let by = 300.0
  pl(u, ((bx, by), (bx + 66, by - 26), (bx + 112, by - 8), (bx + 46, by + 18)), close: true, fill: white, stroke: 0.8pt + ink)
  pl(u, ((bx, by), (bx + 46, by + 18), (bx + 46, by + 46), (bx, by + 28)), close: true, fill: rgb("#e0e0e0"), stroke: 0.8pt + ink)
  pl(u, ((bx + 46, by + 18), (bx + 112, by - 8), (bx + 112, by + 20), (bx + 46, by + 46)), close: true, fill: rgb("#efefef"), stroke: 0.8pt + ink)
  // 端电极
  pl(u, ((bx, by), (bx + 14, by - 5), (bx + 14, by + 22), (bx, by + 28)), close: true, fill: rgb("#b8b8b8"), stroke: 0.5pt + ink)
  pl(u, ((bx + 98, by - 3), (bx + 112, by - 8), (bx + 112, by + 20), (bx + 98, by + 25)), close: true, fill: rgb("#b8b8b8"), stroke: 0.5pt + ink)
  // 电感符号
  ln(u, (196, 312), (224, 312), stroke: 0.8pt + ink)
  for i in range(0, 4) {
    let x = 224 + i * 16
    curve(u, ((x, 312), (x + 4, 300), (x + 12, 300), (x + 16, 312)), stroke: 0.8pt + ink)
  }
  ln(u, (288, 312), (316, 312), stroke: 0.8pt + ink)

  // ---------- 右侧曲线图 ----------
  let x0 = 380.0
  let y0 = 330.0
  let x1 = 634.0
  let y1 = 56.0
  let lx(f) = x0 + calc.log(f) / 3.5 * (x1 - x0)
  let ly(z) = y0 - calc.log(z) / 4.0 * (y0 - y1)
  for d in range(0, 4) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = calc.pow(10, d) * m
      ln(u, (lx(f), y1), (lx(f), y0), stroke: 0.25pt + rgb("#c4c4c4"))
    }
  }
  for d in range(0, 5) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let z = calc.pow(10, d) * m
      if z <= 10000 { ln(u, (x0, ly(z)), (x1, ly(z)), stroke: 0.25pt + rgb("#c4c4c4")) }
    }
  }
  rect(u, x0, y1, x1, y0, stroke: 0.7pt + ink)
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
    txt(u, lx(calc.pow(10, i)), y0 + 12, lab, size: 6pt)
  }
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000"), (4, "10000")) {
    txt(u, x0 - 6, ly(calc.pow(10, i)), lab, size: 6pt, anchor: "right")
  }
  txt(u, 506, y0 + 26, "频率 [MHz]", size: 6.5pt)
  txt(u, 360, 190, "阻抗[$Omega$]", size: 6.5pt, angle: 90deg)
  // Z（黑）、XL（红）、R（灰）
  curve(u, ((x0, ly(60)), (lx(1.5), ly(120)), (lx(5), ly(260)), (lx(10), ly(420)), (lx(20), ly(700)), (lx(50), ly(1150)), (lx(100), ly(1900)), (lx(200), ly(2600)), (lx(300), ly(2850)), (lx(500), ly(2600)), (lx(1000), ly(2200)), (lx(2000), ly(1600))), stroke: 1.3pt + ink)
  curve(u, ((x0, ly(75)), (lx(1.5), ly(150)), (lx(5), ly(320)), (lx(10), ly(500)), (lx(20), ly(760)), (lx(50), ly(930)), (lx(100), ly(980)), (lx(200), ly(700)), (lx(300), ly(420))), stroke: 1.2pt + red)
  curve(u, ((x0, ly(32)), (lx(1.5), ly(55)), (lx(5), ly(130)), (lx(10), ly(240)), (lx(20), ly(470)), (lx(50), ly(1100)), (lx(100), ly(1900)), (lx(200), ly(2550)), (lx(300), ly(2800)), (lx(500), ly(2500)), (lx(1000), ly(1200)), (lx(2000), ly(400))), stroke: 1.2pt + rgb("#666666"))
  // 图例
  ln(u, (430, 372), (462, 372), stroke: 1.2pt + ink)
  txt(u, 466, 372, "Z", size: 6.5pt, anchor: "left")
  ln(u, (500, 372), (532, 372), stroke: 1.2pt + red)
  txt(u, 536, 372, "XL", size: 6.5pt, anchor: "left")
  ln(u, (566, 372), (598, 372), stroke: 1.2pt + rgb("#666666"))
  txt(u, 602, 372, "R", size: 6.5pt, anchor: "left")
})
