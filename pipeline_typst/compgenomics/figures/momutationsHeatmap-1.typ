// 突变矩阵热图（Mutation data，蓝=0 / 红=1）：行列聚类树、顶部 cms 注释条与色标 0..1。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 0 蓝、1 红（中间经过浅蓝/黄）
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v))
  let pal = (rgb("#2f5fb0"), rgb("#3f74c0"), rgb("#6f9fd8"), rgb("#a8c8e8"), rgb("#e8e8c0"), rgb("#ffe060"), rgb("#ff8020"), rgb("#e02010"))
  pal.at(calc.max(0, calc.min(7, int(calc.floor(t * 7 + 0.5)))))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(470, 52), text(size: 14.2pt, weight: "bold")[突变数据], anchor: "center")
  // 热图区域：x 110..750（110 列），y 136..880（100 行）
  let hx0 = 110
  let hx1 = 750
  let hy0 = 136
  let hy1 = 880
  let ncol = 110
  let nrow = 100
  for c in range(ncol) {
    let t = c / ncol
    for r in range(nrow) {
      // 突变概率：中间样本略高、边缘样本（CMS3）也高；行按突变频率分层
      let mut = 0.12 + 0.25 * calc.pow(calc.abs(t - 0.5) * 2, 1.5) + 0.1 * rnd(r, 2)
      if rnd(r, 3) > 0.86 { mut += 0.45 }
      let v = if rnd(c * 17 + r * 5, 7) < mut { 1 } else { 0 }
      draw.rect(P(hx0 + c * (hx1 - hx0) / ncol, hy0 + r * (hy1 - hy0) / nrow), P(hx0 + (c + 1) * (hx1 - hx0) / ncol, hy0 + (r + 1) * (hy1 - hy0) / nrow), fill: cmap(v), stroke: none)
    }
  }
  // 顶部 cms 注释条
  for c in range(ncol) {
    let t = c / ncol
    let col = if t < 0.2 or t > 0.86 { rgb("#40d0e0") } else { rgb("#f08080") }
    draw.rect(P(hx0 + c * (hx1 - hx0) / ncol, 112), P(hx0 + (c + 1) * (hx1 - hx0) / ncol, 134), fill: col, stroke: none)
  }
  draw.content(P(hx1 + 8, 114), text(size: 9.2pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(hx0, hy0), P(hx1, hy1), fill: none, stroke: 1.6pt + black)
  // 顶部聚类树（示意：较密的黑色树）
  let lx(c) = hx0 + (c + 0.5) * (hx1 - hx0) / ncol
  for k in range(11).map(k => k * 10) {
    draw.line(P(lx(k), 108), P(lx(k), 96), P(lx(k + 9), 96), P(lx(k + 9), 108), stroke: 1.4pt + black)
  }
  for k in range(6).map(k => k * 20) {
    draw.line(P(lx(k + 4), 96), P(lx(k + 4), 86), P(lx(k + 14), 86), P(lx(k + 14), 96), stroke: 1.4pt + black)
  }
  draw.line(P(lx(45), 86), P(lx(45), 72), P(lx(85), 72), P(lx(85), 86), stroke: 1.6pt + black)
  // 左侧行聚类树（密集横线）
  for r in range(0, 50).map(k => k * 2) {
    let y1 = hy0 + r * (hy1 - hy0) / nrow
    let y2 = hy0 + calc.min(r + 1, nrow - 1) * (hy1 - hy0) / nrow
    let xm = 92 - 10 * (calc.rem(r, 5))
    draw.line(P(hx0, y1), P(xm, y1), P(xm, y2), P(hx0, y2), stroke: 0.9pt + black)
  }
  draw.line(P(92, hy0), P(52, hy0), P(52, hy1), P(92, hy1), stroke: 1.6pt + black)
  // 右侧色标 0..1
  let cx = 800
  let cy0 = 180
  let cy1 = 470
  for k in range(24) {
    let v = 1 - k / 24
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 24), P(cx + 34, cy0 + (k + 1) * (cy1 - cy0) / 24), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((1, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0, "0")) {
    let yy = cy0 + (1 - v) * (cy1 - cy0)
    draw.content(P(cx + 46, yy), text(size: 9.9pt)[#s], anchor: "west")
  }
  // 图例 cms
  draw.content(P(830, 550), text(size: 10.6pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(830, 590), P(870, 626), fill: rgb("#40d0e0"))
  draw.content(P(880, 598), text(size: 9.6pt)[CMS1], anchor: "west")
  draw.rect(P(830, 640), P(870, 676), fill: rgb("#f08080"))
  draw.content(P(880, 648), text(size: 9.6pt)[CMS3], anchor: "west")
})
