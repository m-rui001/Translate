// =====================================================================
// 图 9.7 —— 常见连续概率分布的形状（均匀、指数、正态、贝塔，四面板竖排）
// 原图：figures/9.7.png（730×1588 px）
// 每面板给出三条密度曲线及右侧颜色图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.0
#let u = W / 730
#set page(width: W*1cm, height: 1620 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#d01818")
#let GR = rgb("#18c018")
#let BL = rgb("#1820e0")
#let cols = (RD, GR, BL)
#let legend(x, y, col, lines) = {
  draw.rect(P(x, y), P(x + 22, y + 22), fill: col, stroke: 1.4pt + K)
  for (i, t) in lines.enumerate() {
    draw.content(P(x + 30, y + 11 + i * 28), text(size: 8.5pt)[#t], anchor: "west")
  }
}
#let axis(x0, x1, y, ticks) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.3pt + K)
  for (t, lab) in ticks {
    let x = x0 + (x1 - x0) * t
    draw.line(P(x, y), P(x, y + 8), stroke: 1.2pt + K)
    draw.content(P(x, y + 26), [#lab], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(730, 1620), fill: white, stroke: none)
  // ---------- 面板 1：均匀分布 [1, 4] ----------
  axis(55, 700, 345, ((0.0, "0"), (0.2, "1"), (0.4, "2"), (0.6, "3"), (0.8, "4"), (1.0, "5")))
  let ux(t) = 55 + t * 645
  draw.line(P(ux(0), 318), P(ux(0.2), 318), stroke: 1.8pt + RD)
  draw.line(P(ux(0.2), 318), P(ux(0.2), 18), stroke: 1.8pt + RD)
  draw.line(P(ux(0.2), 18), P(ux(0.8), 18), stroke: 1.8pt + RD)
  draw.line(P(ux(0.8), 18), P(ux(0.8), 318), stroke: 1.8pt + RD)
  draw.line(P(ux(0.8), 318), P(ux(1.0), 318), stroke: 1.8pt + RD)

  // ---------- 面板 2：指数分布 rate=1/2/4 ----------
  axis(55, 700, 742, ((0.0, "0.0"), (0.25, "0.5"), (0.5, "1.0"), (0.75, "1.5"), (1.0, "2.0")))
  for (k, rate) in (1.0, 2.0, 4.0).enumerate() {
    let pts = ()
    for i in range(0, 121) {
      let x = 2.0 * i / 120
      let v = rate * calc.exp(-rate * x)
      pts.push(P(55 + x / 2 * 645, 732 - 82 * v))
    }
    for i in range(120) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + cols.at(k)) }
    legend(560, 450 + k * 46, cols.at(k), ([rate=#rate],))
  }

  // ---------- 面板 3：正态分布 σ=1/2/4 ----------
  axis(45, 695, 1138, ((0.08, "-5"), (0.5, "0"), (0.92, "5")))
  for (k, sg) in (1.0, 2.0, 4.0).enumerate() {
    let pts = ()
    for i in range(0, 161) {
      let x = -6 + 12 * i / 160
      let v = calc.exp(-x * x / (2 * sg * sg))
      pts.push(P(45 + (x + 6) / 12 * 650, 1118 - 320 * v))
    }
    for i in range(160) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + cols.at(k)) }
    legend(565, 790 + k * 46, cols.at(k), ([σ=#sg],))
  }

  // ---------- 面板 4：贝塔分布 ----------
  axis(45, 695, 1552, ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")))
  // ln B(a, b) = lnΓ(a)+lnΓ(b)-lnΓ(a+b)
  let beta(x, a, b, lB) = {
    calc.exp((a - 1) * calc.ln(x) + (b - 1) * calc.ln(1 - x) - lB)
  }
  for (k, (a, b, lB)) in ((0.5, 0.5, 1.14473), (2.0, 2.0, -1.79176), (2.0, 5.0, -3.40120)).enumerate() {
    let pts = ()
    let n = 200
    for i in range(0, n + 1) {
      let x = 0.005 + 0.99 * i / n
      let v = calc.min(2.0, beta(x, a, b, lB))
      pts.push(P(45 + x * 650, 1532 - 168 * v))
    }
    for i in range(n) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + cols.at(k)) }
    legend(478, 1245 + k * 78, cols.at(k), ([shape1=#a], [shape2=#b]))
  }
})
