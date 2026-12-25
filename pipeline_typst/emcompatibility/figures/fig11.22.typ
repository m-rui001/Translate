// 图 11.22 典型功率电感的阻抗-频率特性、电感-电流特性与封装示意
#import "./_kit.typ": *
#fig(616, 421, 12.5, u => {
  // ---------- 左：阻抗特性 ----------
  let x0 = 60.0
  let y0 = 330.0
  let x1 = 300.0
  let y1 = 56.0
  let lx(f) = x0 + calc.log(f) / 3.0 * (x1 - x0)
  let ly(f) = y0 - calc.log(f) / 5.0 * (y0 - y1)
  for (i, lab) in ((0, "0"), (1, "1"), (2, "10"), (3, "100"), (4, "1000")) {
    let x = x0 + i * (x1 - x0) / 3.0
    ln(u, (x, y1), (x, y0), stroke: 0.4pt + rgb("#666666"))
    txt(u, x, y0 + 12, lab, size: 5.5pt)
  }
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1 000"), (4, "10 000"), (5, "100 000")) {
    let y = y0 - i * (y0 - y1) / 5.0
    ln(u, (x0, y), (x1, y), stroke: 0.4pt + rgb("#666666"))
    txt(u, x0 - 5, y, lab, size: 5.5pt, anchor: "right")
  }
  // 对数次网格
  for d in range(0, 3) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let x = x0 + (d + calc.log(m) / calc.log(10)) * (x1 - x0) / 3.0
      ln(u, (x, y1), (x, y0), stroke: 0.2pt + rgb("#cccccc"))
    }
  }
  for d in range(0, 5) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let y = y0 - (d + calc.log(m) / calc.log(10)) * (y0 - y1) / 5.0
      ln(u, (x0, y), (x1, y), stroke: 0.2pt + rgb("#cccccc"))
    }
  }
  txt(u, 180, 16, "典型阻抗特性：", size: 7pt, anchor: "left")
  txt(u, 180, 366, "频率 [MHz]", size: 8pt)
  txt(u, 20, 190, "阻抗[$Omega$]", size: 8pt, angle: 90deg)
  // 曲线：低频线性上升（+20dB/dec），在 100MHz 附近谐振后下降
  curve(u, ((60, 300), (95, 270), (130, 242), (170, 214), (210, 184), (245, 150), (263, 120), (272, 92), (280, 78), (290, 104), (300, 128)), stroke: 1.0pt + ink)

  // ---------- 右：电感-电流 ----------
  let bx0 = 360.0
  let by0 = 330.0
  let bx1 = 580.0
  let by1 = 56.0
  for (i, lab) in ((0, "0.0"), (1, "5.0"), (2, "10.0"), (3, "15.0"), (4, "20.0")) {
    let x = bx0 + i * (bx1 - bx0) / 4.0
    ln(u, (x, by1), (x, by0), stroke: 0.4pt + rgb("#666666"))
    txt(u, x, by0 + 12, lab, size: 5.5pt)
  }
  for (i, lab) in ((0, "0.0"), (1, "1.0"), (2, "2.0"), (3, "3.0"), (4, "4.0"), (5, "5.0"), (6, "6.0"), (7, "7.0")) {
    let y = by0 - i * (by0 - by1) / 7.0
    ln(u, (bx0, y), (bx1, y), stroke: 0.4pt + rgb("#666666"))
    txt(u, bx0 - 5, y, lab, size: 5.5pt, anchor: "right")
  }
  txt(u, 470, 16, "典型电感与电流特性：", size: 7pt, anchor: "left")
  txt(u, 470, 366, "电流[A]", size: 8pt)
  txt(u, 320, 190, "电感[$mu$H]", size: 8pt, angle: 90deg)
  curve(u, ((360, 92), (420, 96), (460, 104), (500, 122), (525, 152), (544, 198), (558, 126)), stroke: 1.0pt + ink)

  // ---------- 底部封装示意 ----------
  // 电感符号
  let sy = 396.0
  ln(u, (68, sy), (100, sy), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    let x = 100 + i * 20
    curve(u, ((x, sy), (x + 5, sy - 12), (x + 15, sy - 12), (x + 20, sy)), stroke: 0.9pt + ink)
  }
  ln(u, (180, sy), (212, sy), stroke: 0.9pt + ink)
  // 侧视图（线圈 + 磁芯）
  rect(u, 256, 370, 396, 410, fill: rgb("#e8e8e8"), stroke: 0.7pt + ink)
  for i in range(0, 12) {
    ln(u, (270 + i * 9, 372), (270 + i * 9, 408), stroke: 0.8pt + rgb("#666666"))
  }
  ln(u, (256, 384), (236, 384), stroke: 0.8pt + ink)
  ln(u, (396, 384), (420, 384), stroke: 0.8pt + ink)
  // 尺寸标注
  ln(u, (256, 360), (396, 360), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  txt(u, 326, 350, "最大 20.5", size: 6pt)
  txt(u, 316, 420, "$phi$ 0.8 参考值", size: 6pt)
  // 另一圆柱形贴片电感
  circ(u, 470, 386, 22, fill: rgb("#e0e0e0"), stroke: 0.7pt + ink)
  circ(u, 470, 386, 12, fill: rgb("#bbbbbb"), stroke: 0.5pt + ink)
  ln(u, (470, 408), (470, 422), stroke: 1.5pt + ink)
  ln(u, (470, 364), (470, 350), stroke: 1.5pt + ink)
  ln(u, (432, 360), (432, 412), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  txt(u, 420, 388, "最小 1.0", size: 6pt, angle: 90deg)
  ln(u, (512, 360), (512, 412), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  txt(u, 524, 388, "3.0 ±0.5", size: 6pt, angle: 90deg)
})
