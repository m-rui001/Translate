// 图 11.32 共模电感的阻抗-频率特性：(a) 不同直流偏置电流；(b) 不同温度
#import "./_kit.typ": *
#fig(550, 784, 11.5, u => {
  // ---------- (a) ----------
  let x0 = 112.0
  let y0 = 330.0
  let x1 = 408.0
  let y1 = 46.0
  let lx(f) = x0 + calc.log(f) / 4.0 * (x1 - x0)
  let ly(z) = y0 - calc.log(z) / 3.0 * (y0 - y1)
  for d in range(0, 4) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = calc.pow(10, d) * m
      ln(u, (lx(f), y1), (lx(f), y0), stroke: 0.25pt + rgb("#cccccc"))
    }
  }
  for d in range(0, 3) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let z = calc.pow(10, d) * m
      ln(u, (x0, ly(z)), (x1, ly(z)), stroke: 0.25pt + rgb("#cccccc"))
    }
  }
  rect(u, x0, y1, x1, y0, stroke: 0.6pt + ink)
  for (i, lab) in ((0, "1兆赫"), (1, "10兆赫"), (2, "100兆赫"), (3, "1GHz"), (4, "10GHz")) {
    txt(u, lx(calc.pow(10, i)), y0 + 14, lab, size: 5.8pt)
  }
  for (i, lab) in ((0, "1 $Omega$"), (1, "10 $Omega$"), (2, "100 $Omega$"), (3, "1 k$Omega$")) {
    txt(u, x0 - 6, ly(calc.pow(10, i)), lab, size: 5.8pt, anchor: "right")
  }
  txt(u, 260, 20, "(a)", size: 8pt)
  txt(u, 260, y0 + 28, "频率", size: 7pt)
  txt(u, 82, 190, "阻抗", size: 7pt, angle: 90deg)
  // 0 mA（黑）与 100/200/300/400/500 mA 曲线
  curve(u, ((x0, ly(32)), (lx(1e6), ly(58)), (lx(1e7), ly(125)), (lx(1e8), ly(330)), (lx(3e8), ly(620)), (lx(1e9), ly(780)), (lx(2e9), ly(620)), (lx(3e9), ly(400)), (lx(1e10), ly(180))), stroke: 1.2pt + ink)
  let cols = (rgb("#c0392b"), rgb("#555555"), rgb("#c0392b"), rgb("#555555"), rgb("#c0392b"), rgb("#555555"))
  let styles = (none, none, (3pt, 2pt), (3pt, 2pt), none, (3pt, 2pt))
  for k in range(0, 6) {
    let sc = 1.0 - k * 0.075
    let pts = ((x0, ly(2.6 * sc)), (lx(1e6), ly(5.2 * sc)), (lx(1e7), ly(16 * sc)), (lx(1e8), ly(70 * sc)), (lx(3e8), ly(260 * sc)), (lx(1e9), ly(640 * sc)), (lx(2e9), ly(560 * sc)), (lx(3e9), ly(380 * sc)), (lx(1e10), ly(150)))
    curve(u, pts, stroke: 0.9pt + cols.at(k), dash: if k >= 2 { (4pt, 2pt) } else { none })
  }
  // (a) 图例
  let leg = (("0毫安", ink, false), ("100毫安", rgb("#c0392b"), false), ("200毫安", rgb("#555555"), false), ("300毫安", rgb("#c0392b"), true), ("400毫安", rgb("#555555"), true), ("500毫安", rgb("#c0392b"), true))
  for (i, it) in leg.enumerate() {
    let x = 96 + i * 56
    ln(u, (x, 348), (x + 16, 348), stroke: 0.9pt + it.at(1), dash: if it.at(2) { (2.5pt, 1.5pt) } else { none })
    txt(u, x + 20, 348, it.at(0), size: 5pt, anchor: "left")
  }

  // ---------- (b) ----------
  let bx0 = 100.0
  let by0 = 720.0
  let bx1 = 420.0
  let by1 = 420.0
  let lxb(f) = bx0 + calc.log(f) / 3.3 * (bx1 - bx0)
  let lyb(z) = by0 - calc.log(z) / 2.0 * (by0 - by1)
  for d in range(0, 3) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = calc.pow(10, d) * m
      ln(u, (lxb(f), by1), (lxb(f), by0), stroke: 0.25pt + rgb("#cccccc"))
    }
  }
  for d in range(0, 2) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let z = calc.pow(10, d) * m
      ln(u, (bx0, lyb(z)), (bx1, lyb(z)), stroke: 0.25pt + rgb("#cccccc"))
    }
  }
  rect(u, bx0, by1, bx1, by0, stroke: 0.6pt + ink)
  for (i, lab) in ((0, "1兆赫"), (1, "10兆赫"), (2, "100兆赫"), (3, "1GHz")) {
    txt(u, lxb(calc.pow(10, i)), by0 + 14, lab, size: 5.8pt)
  }
  for (i, lab) in ((0, "10 $Omega$"), (1, "100 $Omega$"), (2, "1000 $Omega$")) {
    txt(u, bx0 - 6, lyb(calc.pow(10, i + 1)), lab, size: 5.8pt, anchor: "right")
  }
  txt(u, 260, 390, "(b)", size: 8pt)
  txt(u, 260, by0 + 28, "频率", size: 7pt)
  txt(u, 70, 570, "阻抗", size: 7pt, angle: 90deg)
  // 多条温度曲线（紫色平坦到红色更低峰）
  let tc = (rgb("#2f4b9f"), rgb("#3f6fb5"), rgb("#5a8fc8"), rgb("#7aaad8"), rgb("#9a8fc0"), rgb("#b07ab0"), rgb("#c05a8a"), rgb("#cc3a50"), rgb("#b02020"))
  for (k, col) in tc.enumerate() {
    let peak = 950.0 - k * 75.0
    let pts = ((bx0, lyb(12)), (lxb(1e7), lyb(45)), (lxb(5e7), lyb(180)), (lxb(1e8), lyb(430)), (lxb(2e8), lyb(peak * 0.86)), (lxb(3e8), lyb(peak)), (lxb(5e8), lyb(peak * 0.76)), (lxb(1e9), lyb(360)), (lxb(1.5e9), lyb(120)), (lxb(2e9), lyb(28)))
    curve(u, pts, stroke: 0.8pt + col)
  }
  // (b) 图例
  let tl = ("-55 C", "-25 C", "0 C", "25 C", "55 C", "85 C", "105 C", "125 C", "160 C")
  for (i, lab) in tl.enumerate() {
    let x = 48 + i * 54
    ln(u, (x, 756), (x + 14, 756), stroke: 0.8pt + tc.at(i))
    txt(u, x + 17, 756, lab, size: 4.5pt, anchor: "left")
  }
})
