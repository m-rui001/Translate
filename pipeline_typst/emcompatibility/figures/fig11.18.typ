// 图 11.18 不同介质 MLCC 的电容随时间老化（对数时间）
#import "./_kit.typ": *
#fig(503, 255, 11.5, u => {
  let c = (rgb("#1f4e9c"), rgb("#d97706"), rgb("#8a8a8a"), rgb("#e0a020"))
  let x0 = 46.0
  let y0 = 224.0
  let x1 = 486.0
  let y1 = 42.0
  rect(u, x0, y1, x1, y0, stroke: 0.5pt + rgb("#888888"))
  // y 10..-30
  for (i, lab) in ((0, "10"), (1, "5"), (2, "0"), (3, "-5"), (4, "-10"), (5, "-15"), (6, "-20"), (7, "-25"), (8, "-30")) {
    let y = y1 + i * (y0 - y1) / 8.0
    ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x0 - 5, y, lab, size: 5.5pt, anchor: "right")
  }
  // x 1..100000 log
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000"), (4, "10000"), (5, "100000")) {
    let x = x0 + i * (x1 - x0) / 5.0
    ln(u, (x, y1), (x, y0), stroke: 0.3pt + rgb("#d8d8d8"))
    txt(u, x, y0 + 12, lab, size: 5.5pt)
  }
  // 次网格
  for dec in range(0, 5) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let x = x0 + (dec + calc.log(m) / calc.log(10)) * (x1 - x0) / 5.0
      ln(u, (x, y1), (x, y0), stroke: 0.2pt + rgb("#e8e8e8"))
    }
  }
  txt(u, 18, 132, "电容变化[%]", size: 6pt, angle: 90deg)
  txt(u, 260, 244, "时间[小时]", size: 6pt)
  let yof(v) = y1 + (10 - v) / 40.0 * (y0 - y1)
  // 曲线
  ln(u, (x0, yof(0)), (x1, yof(0)), stroke: 1.1pt + c.at(0))
  txt(u, 260, yof(0) - 12, "C0G（典型值 0%）", size: 6pt, fill: c.at(0), anchor: "right")
  ln(u, (x0, yof(0)), (x1, yof(-10)), stroke: 1.1pt + c.at(1))
  txt(u, 430, yof(-6), "X7R、X5R（典型值-2%）", size: 6pt, fill: c.at(1), anchor: "right")
  ln(u, (x0, yof(0)), (x1, yof(-15.5)), stroke: 1.0pt + c.at(2))
  txt(u, 400, yof(-11), "Z5U（典型值-3%）", size: 6pt, fill: c.at(2), anchor: "right")
  ln(u, (x0, yof(0)), (x1, yof(-25)), stroke: 1.1pt + c.at(3))
  txt(u, 350, yof(-16), "Y5V（典型值-5%）", size: 6pt, fill: c.at(3), anchor: "right")
})
