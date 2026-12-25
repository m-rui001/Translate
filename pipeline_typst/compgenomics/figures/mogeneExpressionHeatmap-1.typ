// 基因表达聚类热图：全部基因 × 样本，行列聚类树，cms 注释条（CMS1 青/CMS3 粉），色标 0..25。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43858.5453))
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v / 25))
  let pal = (rgb("#2a3a9a"), rgb("#3050b0"), rgb("#4a70c8"), rgb("#6a90d0"), rgb("#a0b8d8"), rgb("#e8e0a0"), rgb("#fff090"), rgb("#ffe050"), rgb("#ffb030"), rgb("#f07020"), rgb("#d02010"), rgb("#b00000"))
  pal.at(calc.max(0, calc.min(11, int(calc.floor(t * 11 + 0.5)))))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(420, 40), text(size: 12.0pt, weight: "bold")[基因表达数据], anchor: "center")
  // 热图区域：x 160..730（120 列），y 60..820（150 行）
  let hx0 = 160
  let hx1 = 730
  let hy0 = 60
  let hy1 = 820
  let ncol = 120
  let nrow = 150
  for c in range(ncol) {
    // 列模式：约 2 个子群（左 30%、右 70%），中段偏红
    let t = c / ncol
    for r in range(nrow) {
      let uy = r / nrow
      let base = 6 + 8 * calc.sin(uy * 14 + 1.0) * calc.cos(uy * 5.5)
      if t > 0.12 and t < 0.42 { base += 4 * calc.sin(uy * 9 + 2.2) } else { base += 3 * calc.sin(uy * 12 + 0.4) }
      let v = calc.max(0, base + (rnd(c * 7 + r * 3, 1) - 0.5) * 5)
      draw.rect(P(hx0 + c * (hx1 - hx0) / ncol, hy0 + r * (hy1 - hy0) / nrow), P(hx0 + (c + 1) * (hx1 - hx0) / ncol, hy0 + (r + 1) * (hy1 - hy0) / nrow), fill: cmap(v), stroke: none)
    }
  }
  // 顶部 cms 注释条
  for c in range(ncol) {
    let t = c / ncol
    let col = if t < 0.42 { rgb("#f08080") } else { rgb("#40d0e0") }
    draw.rect(P(hx0 + c * (hx1 - hx0) / ncol, 30), P(hx0 + (c + 1) * (hx1 - hx0) / ncol, 56), fill: col, stroke: none)
  }
  draw.rect(P(hx0, hy0), P(hx1, hy1), fill: none, stroke: 1.6pt + black)
  // 顶部聚类树（示意）
  let lx(c) = hx0 + (c + 0.5) * (hx1 - hx0) / ncol
  draw.line(P(lx(10), 26), P(lx(10), 10), P(lx(60), 10), P(lx(60), 26), stroke: 1.8pt + black)
  draw.line(P(lx(70), 26), P(lx(70), 14), P(lx(110), 14), P(lx(110), 26), stroke: 1.8pt + black)
  draw.line(P(lx(35), 10), P(lx(35), 2), P(lx(90), 2), P(lx(90), 14), stroke: 1.8pt + black)
  // 左侧行聚类树（横线密集）
  for r in range(0, 50).map(k => k * 2) {
    let y1 = hy0 + r * (hy1 - hy0) / nrow
    let y2 = hy0 + calc.min(r + 1, nrow - 1) * (hy1 - hy0) / nrow
    let xm = 140 - 8 * (calc.rem(r, 8))
    draw.line(P(hx0, y1), P(xm, y1), P(xm, y2), P(hx0, y2), stroke: 0.9pt + black)
  }
  for k in range(15).map(k => k * 2) {
    let y1 = hy0 + k * 5 * (hy1 - hy0) / nrow
    let y2 = hy0 + (k + 2) * 5 * (hy1 - hy0) / nrow
    draw.line(P(140, y1), P(100, y1), P(100, y2), P(140, y2), stroke: 1.4pt + black)
  }
  draw.line(P(100, hy0), P(60, hy0), P(60, hy1), P(100, hy1), stroke: 1.6pt + black)

  // 右侧色标
  let cx = 790
  let cy0 = 150
  let cy1 = 640
  for k in range(32) {
    let v = 25 - 25 * k / 32
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 32), P(cx + 36, cy0 + (k + 1) * (cy1 - cy0) / 32), fill: cmap(v), stroke: none)
  }
  draw.rect(P(cx, cy0), P(cx + 36, cy1), fill: none, stroke: 1.6pt + black)
  for v in (0, 5, 10, 15, 20, 25) {
    let yy = cy1 - v / 25 * (cy1 - cy0)
    draw.content(P(cx + 48, yy), text(size: 9.2pt)[#v], anchor: "west")
  }
  draw.content(P(780, 700), text(size: 9.2pt, weight: "bold")[cms], anchor: "west")
  draw.rect(P(780, 730), P(818, 764), fill: rgb("#40d0e0"))
  draw.content(P(828, 736), text(size: 8.5pt)[CMS1], anchor: "west")
  draw.rect(P(780, 778), P(818, 812), fill: rgb("#f08080"))
  draw.content(P(828, 784), text(size: 8.5pt)[CMS3], anchor: "west")
})
