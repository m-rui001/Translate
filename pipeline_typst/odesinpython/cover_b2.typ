#import "../_b2coverkit.typ": b2cover
#import "@preview/cetz:0.5.3": canvas

// 封面主图：初值问题的斜率场 + 一条积分曲线，节点表示数值步进
#let odes-art(w, c1, c2, c3) = {
  let unit = w / 12.0
  canvas(length: unit, {
    import "@preview/cetz:0.5.3": draw
    let soft = c3.transparentize(62%)
    let faint = c3.transparentize(78%)

    // 坐标轴
    draw.line((0.55, 0.55), (11.55, 0.55), stroke: (paint: soft, thickness: 0.7pt),
      mark: (end: "stealth", scale: 0.45, fill: soft))
    draw.line((0.55, 0.55), (0.55, 5.05), stroke: (paint: soft, thickness: 0.7pt),
      mark: (end: "stealth", scale: 0.45, fill: soft))

    // 斜率场：dy/dx = 0.36 (y - 0.8)(4.5 - y)
    for xi in range(14) {
      let x = 1.15 + xi * 0.78
      for yi in range(8) {
        let y = 0.95 + yi * 0.52
        let m = 0.36 * (y - 0.8) * (4.5 - y)
        let d = 0.24 / calc.sqrt(1 + m * m)
        draw.line((x - d, y - m * d), (x + d, y + m * d),
          stroke: (paint: faint, thickness: 0.55pt))
      }
    }

    // 积分曲线
    let pts = range(0, 101).map(k => {
      let x = 0.75 + k * 10.6 / 100
      let y = 0.82 + 3.68 / (1 + calc.exp(-0.82 * (x - 5.35)))
      (x, y)
    })
    draw.catmull(..pts, stroke: (paint: c1.transparentize(84%), thickness: 7pt))
    draw.catmull(..pts, stroke: (paint: c1, thickness: 1.9pt))

    // 另一条相邻积分曲线（对照）
    let pts2 = range(0, 101).map(k => {
      let x = 0.75 + k * 10.6 / 100
      let y = 1.15 + 3.68 / (1 + calc.exp(-0.78 * (x - 6.55)))
      (x, y)
    })
    draw.catmull(..pts2, stroke: (paint: c2.transparentize(48%), thickness: 1pt, dash: (3pt, 2.5pt)))

    // 数值步进节点与初值
    let node-ys = (0.82 + 3.68 / (1 + calc.exp(-0.82 * (0 - 5.35))))
    let x0 = 1.55
    let y0 = 0.82 + 3.68 / (1 + calc.exp(-0.82 * (x0 - 5.35)))
    draw.line((x0, 0.55), (x0, y0), stroke: (paint: c3.transparentize(70%), thickness: 0.6pt, dash: (2pt, 2pt)))
    draw.line((0.55, y0), (x0, y0), stroke: (paint: c3.transparentize(70%), thickness: 0.6pt, dash: (2pt, 2pt)))
    draw.circle((x0, y0), radius: 0.11, fill: c3, stroke: (paint: c1, thickness: 1.5pt))
    for xk in (3.3, 4.6, 5.9, 7.2, 8.5, 9.8) {
      let yk = 0.82 + 3.68 / (1 + calc.exp(-0.82 * (xk - 5.35)))
      draw.circle((xk, yk), radius: 0.075, fill: c2, stroke: (paint: (rgb("#0f1d30")), thickness: 1pt))
    }

    // 少量数学标注
    draw.content((11.25, 0.32), anchor: "center", text(size: 10pt, fill: soft, $t$))
    draw.content((0.30, 4.75), anchor: "center", text(size: 10pt, fill: soft, $y$))
    draw.content((1.95, y0 + 0.38), anchor: "center", text(size: 9pt, fill: c3.transparentize(25%), $y_0$))
  })
}

#let b2cover-page() = b2cover((
  layout: "dark",
  art-fn: odes-art,
  title-font: "sans",
  panel: rgb("#0f1d30"),
  panel2: rgb("#1c3552"),
  accent: rgb("#f0b45f"),
  accent2: rgb("#76d6c8"),
  bg: rgb("#f4f1e8"),
  ink: rgb("#1b2433"),
  kicker: "SIMULA SPRINGERBRIEFS ON COMPUTING 15 · SPRINGER 2024",
  w: 17cm,
  h: 24cm,
  title: ("用 Python 求解", "常微分方程"),
  sub: ("数值方法、初值问题与 Python 实现",),
  orig: "Solving Ordinary Differential Equations in Python",
  author: ("Joakim Sundnes　著",),
  author-en: ("Springer · 2024",),
  footer: ("原书 Solving Ordinary Differential Equations in Python · Springer（2024）· CC BY 4.0", "中文全译本 · 坟头草 译 · 开放获取"),
  tags: ("常微分方程", "Python", "数值解法", "初值问题"),
))
