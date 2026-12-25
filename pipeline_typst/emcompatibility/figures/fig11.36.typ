// 图 11.36 共模扼流圈（WE-CNSW 744230121）尺寸、内部接法与共模/差模阻抗曲线
#import "./_kit.typ": *
#fig(587, 350, 12.0, u => {
  // ---------- 尺寸图 ----------
  let ink2 = rgb("#333333")
  // 正视图
  rect(u, 52, 46, 112, 72, fill: white, stroke: 0.8pt + ink2)
  rect(u, 52, 72, 112, 82, fill: rgb("#e0e0e0"), stroke: 0.5pt + ink2)
  for i in range(0, 8) { ln(u, (56 + i * 7, 72), (58 + i * 7, 82), stroke: 0.5pt + ink2) }
  ln(u, (52, 30), (112, 30), stroke: 0.5pt + ink2, mark: (start: "stealth", end: "stealth", scale: 0.25))
  ln(u, (52, 36), (52, 46), stroke: 0.4pt + ink2)
  ln(u, (112, 36), (112, 46), stroke: 0.4pt + ink2)
  txt(u, 82, 20, "1.6 ±0.1", size: 5.5pt)
  // 侧视图
  rect(u, 140, 46, 170, 82, fill: white, stroke: 0.8pt + ink2)
  rect(u, 140, 46, 170, 56, fill: rgb("#e0e0e0"), stroke: 0.5pt + ink2)
  ln(u, (132, 46), (132, 82), stroke: 0.5pt + ink2, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 124, 64, "1.1 ±0.1", size: 5.5pt, angle: 90deg)
  // 另一视图（高 0.85）
  rect(u, 52, 100, 112, 124, fill: white, stroke: 0.8pt + ink2)
  ln(u, (126, 100), (126, 124), stroke: 0.5pt + ink2, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 140, 112, "0.85 ±0.1", size: 5.5pt, angle: 90deg)
  // 立体图
  pl(u, ((162, 118), (182, 100), (222, 108), (202, 126)), close: true, fill: white, stroke: 0.8pt + ink2)
  pl(u, ((162, 118), (202, 126), (202, 148), (162, 140)), close: true, fill: rgb("#d8d8d8"), stroke: 0.8pt + ink2)
  pl(u, ((202, 126), (222, 108), (222, 130), (202, 148)), close: true, fill: rgb("#eeeeee"), stroke: 0.8pt + ink2)
  for i in range(0, 5) { ln(u, (166 + i * 7, 122 + i * 2), (166 + i * 7, 140 + i * 2), stroke: 0.5pt + ink2) }
  // 内部接法：耦合电感符号 4 3 / 1 2
  circ(u, 46, 182, 7, stroke: 0.8pt + ink2)
  txt(u, 46, 182, "①", size: 6pt)
  txt(u, 62, 172, "4", size: 5.5pt)
  txt(u, 64, 180, "3", size: 5.5pt, anchor: "left")
  for i in range(0, 4) { curve(u, ((70 + i * 15, 168), (75 + i * 15, 160), (82 + i * 15, 160), (86 + i * 15, 168)), stroke: 0.8pt + ink2) }
  ln(u, (130, 168), (150, 168), stroke: 0.8pt + ink2)
  ln(u, (150, 168), (150, 158), stroke: 0.8pt + ink2)
  txt(u, 150, 152, "3", size: 5.5pt)
  for i in range(0, 4) { curve(u, ((70 + i * 15, 190), (75 + i * 15, 198), (82 + i * 15, 198), (86 + i * 15, 190)), stroke: 0.8pt + ink2) }
  ln(u, (130, 190), (150, 190), stroke: 0.8pt + ink2)
  ln(u, (150, 190), (150, 200), stroke: 0.8pt + ink2)
  txt(u, 150, 210, "2", size: 5.5pt)
  txt(u, 52, 180, "1", size: 5.5pt, anchor: "left")
  circ(u, 44, 202, 7, stroke: 0.8pt + ink2)
  txt(u, 44, 202, "②", size: 6pt)
  // 同名端星号
  txt(u, 56, 154, "*", size: 7pt)
  txt(u, 56, 210, "*", size: 7pt)
  // 文字
  txt(u, 160, 240, "WE-CNSW SMT共模", size: 6.2pt, weight: "bold")
  txt(u, 160, 254, "线路滤波器 744230121", size: 6.2pt, weight: "bold")

  // ---------- 右侧曲线图 ----------
  let x0 = 310.0
  let y0 = 328.0
  let x1 = 584.0
  let y1 = 44.0
  let lx(f) = x0 + calc.log(f) / 3.7 * (x1 - x0)
  let ly(z) = y0 - calc.log(z) / 3.0 * (y0 - y1)
  for d in range(0, 4) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = calc.pow(10, d) * m
      ln(u, (lx(f), y1), (lx(f), y0), stroke: 0.25pt + rgb("#c4c4c4"))
    }
  }
  for d in range(0, 3) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let z = calc.pow(10, d) * m
      ln(u, (x0, ly(z)), (x1, ly(z)), stroke: 0.25pt + rgb("#c4c4c4"))
    }
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
    txt(u, lx(calc.pow(10, i)), y0 + 12, lab, size: 5.8pt)
  }
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
    txt(u, x0 - 6, ly(calc.pow(10, i)), lab, size: 5.8pt, anchor: "right")
  }
  txt(u, 448, y0 + 26, "频率 [MHz]", size: 6.5pt)
  txt(u, 288, 186, "阻抗[$Omega$]", size: 6.5pt, angle: 90deg)
  // Z(comm) 黑色
  curve(u, ((x0, ly(2.4)), (lx(3), ly(5)), (lx(10), ly(14)), (lx(30), ly(55)), (lx(100), ly(170)), (lx(300), ly(300)), (lx(600), ly(380)), (lx(1000), ly(420)), (lx(2000), ly(430)), (lx(3000), ly(390))), stroke: 1.4pt + ink)
  // Z(diff) 红色虚线
  curve(u, ((lx(30), ly(1.3)), (lx(100), ly(4)), (lx(300), ly(16)), (lx(600), ly(42)), (lx(1000), ly(105)), (lx(2000), ly(260)), (lx(3000), ly(430))), stroke: 1.3pt + red, dash: (5pt, 3pt))
  // 图例
  ln(u, (350, 150), (380, 150), stroke: 1.2pt + ink)
  txt(u, 384, 150, "Z（通讯）", size: 6pt, anchor: "left")
  ln(u, (462, 150), (492, 150), stroke: 1.2pt + red, dash: (5pt, 3pt))
  txt(u, 496, 150, "Z（差异）", size: 6pt, anchor: "left")
})
