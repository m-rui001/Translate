// 图 11.19 不同介质 MLCC 的电容随频率变化
#import "./_kit.typ": *
#fig(503, 251, 11.5, u => {
  let c = (rgb("#1f4e9c"), rgb("#d97706"), rgb("#2e8b57"), rgb("#1f4e9c"))
  let x0 = 52.0
  let y0 = 216.0
  let x1 = 486.0
  let y1 = 38.0
  rect(u, x0, y1, x1, y0, stroke: 0.5pt + rgb("#888888"))
  for (i, lab) in ((0, "10"), (1, "5"), (2, "0"), (3, "-5"), (4, "-10"), (5, "-15"), (6, "-20"), (7, "-25"), (8, "-30"), (9, "-35"), (10, "-40")) {
    let y = y1 + i * (y0 - y1) / 10.0
    ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x0 - 5, y, lab, size: 5.5pt, anchor: "right")
  }
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000"), (4, "10000")) {
    let x = x0 + i * (x1 - x0) / 4.0
    ln(u, (x, y1), (x, y0), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x, y0 + 12, lab, size: 5.5pt)
  }
  for dec in range(0, 4) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let x = x0 + (dec + calc.log(m) / calc.log(10)) * (x1 - x0) / 4.0
      ln(u, (x, y1), (x, y0), stroke: 0.2pt + rgb("#e8e8e8"))
    }
  }
  txt(u, 20, 128, "电容变化[%]", size: 6pt, angle: 90deg)
  txt(u, 268, 238, "频率 [kHz]", size: 6pt)
  let yof(v) = y1 + (10 - v) / 50.0 * (y0 - y1)
  // 曲线
  ln(u, (x0, yof(0)), (x1, yof(0)), stroke: 1.1pt + c.at(0))
  curve(u, ((x0, yof(0)), (120, yof(0)), (240, yof(-1.5)), (360, yof(-4.5)), (x1, yof(-9))), stroke: 1.1pt + c.at(1))
  curve(u, ((x0, yof(0)), (90, yof(1.0)), (160, yof(-0.5)), (280, yof(-4.5)), (380, yof(-12)), (x1, yof(-19))), stroke: 1.1pt + c.at(2))
  curve(u, ((x0, yof(0)), (60, yof(-1.0)), (110, yof(-4.5)), (170, yof(-10)), (250, yof(-18)), (350, yof(-25)), (x1, yof(-33))), stroke: 1.1pt + c.at(3))
  txt(u, 455, yof(3), "C0G", size: 6pt, fill: c.at(0), anchor: "right")
  txt(u, 455, yof(-4), "X7R", size: 6pt, fill: c.at(1), anchor: "right")
  txt(u, 470, yof(-14), "Z5U", size: 6pt, fill: c.at(2), anchor: "right")
  txt(u, 470, yof(-27), "Y5V", size: 6pt, fill: c.at(3), anchor: "right")
})
