// 图 2.6：log10 |Delta p_cusp| 的二维图（六面板）
#set page(width: 15cm, height: (15 * 683 / 1164) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1164
#let H = 683
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110
  let w = 245
  let h = 170
  let ytop = 50
  let ybot = 355
  for (ri, ry) in ((0, ytop), (1, ybot)) {
    for ci in range(0, 3) {
      let ox = x0 + ci * 315
      let X(v) = ox + (v + 4) / 14 * w
      let Y(v) = ry + (1 - (v + 1) / 2) * h
      // 色块：由上到下从红到蓝渐变（近似原图 RdYlBu 反转）
      let n = 24
      for k in range(0, n) {
        let t = k / (n - 1)
        let col = if t < 0.15 { rgb("#b2182b") } else if t < 0.3 { rgb("#d6604d") } else if t < 0.45 { rgb("#f4a582") } else if t < 0.6 { rgb("#fddbc7") } else if t < 0.75 { rgb("#d1e5f0") } else if t < 0.9 { rgb("#92c5de") } else { rgb("#2166ac") }
        draw.rect(P(ox, ry + k * h / n), P(ox + w, ry + (k + 1) * h / n), fill: col, stroke: none)
      }
      draw.rect(P(ox, ry), P(ox + w, ry + h), stroke: 0.6pt + ink)
      // 黑色等值线（log |Delta p_cusp| = 0）
      draw.catmull(P(ox + 0.32 * w, ry + 0.08 * h), P(ox + 0.42 * w, ry + 0.25 * h), P(ox + 0.55 * w, ry + 0.45 * h), P(ox + 0.68 * w, ry + 0.68 * h), P(ox + 0.75 * w, ry + 0.9 * h), stroke: 1pt + ink)
      draw.catmull(P(ox + 0.32 * w, ry + 0.08 * h), P(ox + 0.45 * w, ry + 0.3 * h), P(ox + 0.62 * w, ry + 0.55 * h), P(ox + 0.80 * w, ry + 0.75 * h), P(ox + 0.88 * w, ry + 0.95 * h), stroke: 1pt + ink)
      // 坐标轴刻度
      draw.content(P(ox + w / 2, ry + h + 18), text(size: 6.5pt)[$r sin theta$])
      draw.content(P(ox - 26, ry + h / 2), text(size: 6.5pt, rotate(-90deg, reflow: true)[$r cos theta$]))
      for v in (-2, 0, 2, 4, 6) {
        let xx = ox + (v + 4) / 14 * w
        draw.content(P(xx, ry + h + 6), text(size: 5pt, str(v)))
        draw.line(P(xx, ry + h), P(xx, ry + h + 3), stroke: 0.4pt + ink)
      }
      for v in (-1, 0, 1) {
        let yy = ry + (1 - (v + 1) / 2) * h
        draw.content(P(ox - 3, yy), anchor: "east", text(size: 5pt, str(v)))
        draw.line(P(ox, yy), P(ox - 3, yy), stroke: 0.4pt + ink)
      }
      // 面板顶部参数
      let ws = ("-0.039", "-0.040", "-0.041").at(ci)
      draw.content(P(ox + w / 2, ry - 18), text(size: 6pt)[$W_s = #ws$])
    }
    // 右侧色标
    let cbx = 1075
    draw.rect(P(cbx, ry), P(cbx + 10, ry + h), fill: rgb("#e8e8e8"), stroke: 0.5pt + ink)
    for k in range(0, 20) {
      let t = k / 19
      let col = if t < 0.15 { rgb("#2166ac") } else if t < 0.3 { rgb("#92c5de") } else if t < 0.5 { rgb("#fddbc7") } else if t < 0.7 { rgb("#f4a582") } else if t < 0.85 { rgb("#d6604d") } else { rgb("#b2182b") }
      draw.rect(P(cbx, ry + h - (k + 1) * h / 20), P(cbx + 10, ry + h - k * h / 20), fill: col, stroke: none)
    }
    let (v0, v1) = if ri == 0 { (-1.4, 0.2) } else { (-2.0, -0.4) }
    for j in range(0, 7) {
      let vv = v0 + j * (v1 - v0) / 6
      let yy = ry + h - j * h / 6
      draw.content(P(cbx + 14, yy), anchor: "west", text(size: 5.2pt, str(calc.round(vv, digits: 2))))
    }
  }
})
