// 游程编码（RLE）示意：向量编码为游程值（Run Values）与游程长度（Run Lengths）。原图 906×435。
#set page(width: 12cm, height: 5.762cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12.0 / 906
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(906, 435), fill: white, stroke: none)
  let vec = (2, 3, 3, 2, 0, 0, 0, 0, 1, 1, 2, 2, 2, 1, 1, 2, 3, 3, 2, 1)
  let n = vec.len()
  let x0 = 102
  let x1 = 900
  let cw = (x1 - x0) / n
  // 顶部蓝色条形图（数值高度）
  let ybar0 = 24
  let ybar1 = 124
  for (i, v) in vec.enumerate() {
    if v > 0 {
      let h = v / 3 * (ybar1 - ybar0)
      draw.rect(P(x0 + i * cw + 3, ybar1 - h), P(x0 + (i + 1) * cw - 3, ybar1), fill: rgb("#4472c4"), stroke: none)
    }
  }
  // 向量格子
  let vy0 = 130
  let vy1 = 174
  for (i, v) in vec.enumerate() {
    draw.rect(P(x0 + i * cw, vy0), P(x0 + (i + 1) * cw, vy1), fill: rgb("#f2f2f2"), stroke: 0.8pt + rgb("#999999"))
    draw.content(P(x0 + (i + 0.5) * cw, (vy0 + vy1) / 2), text(size: 11pt)[#v], anchor: "center")
  }
  draw.content(P(28, (vy0 + vy1) / 2), text(size: 12pt)[Vector], anchor: "west")
  // 游程边界（每段下方横线）
  let runs = ((0, 1, 2), (1, 2, 3), (3, 1, 2), (4, 4, 0), (8, 2, 1), (10, 3, 2), (13, 2, 1), (15, 1, 2), (16, 2, 3), (18, 1, 2), (19, 1, 1))
  for (start, len, val) in runs {
    let xa = x0 + start * cw
    let xb = x0 + (start + len) * cw
    draw.line(P(xa, vy1 + 2), P(xb, vy1 + 2), stroke: 2.2pt + rgb("#333333"))
  }
  // 箭头：Encoding
  let rv_y0 = 282
  let rv_y1 = 326
  let nl = runs.len()
  let rw = 52
  let rx0 = 236
  for (i, r) in runs.enumerate() {
    let start = r.at(0)
    let len = r.at(1)
    let srcx = x0 + (start + len / 2) * cw
    let dstx = rx0 + (i + 0.5) * rw
    draw.line(P(srcx, vy1 + 4), P(dstx, rv_y0 - 4), stroke: 1.6pt + rgb("#222222"), mark: (end: "stealth"))
  }
  draw.content(P(120, 232), text(size: 12pt)[Encoding], anchor: "center")
  // Run Values 行
  for (i, r) in runs.enumerate() {
    draw.rect(P(rx0 + i * rw, rv_y0), P(rx0 + (i + 1) * rw, rv_y1), fill: rgb("#f2f2f2"), stroke: 0.8pt + rgb("#999999"))
    draw.content(P(rx0 + (i + 0.5) * rw, (rv_y0 + rv_y1) / 2), text(size: 11pt)[#(r.at(2))], anchor: "center")
  }
  draw.content(P(170, (rv_y0 + rv_y1) / 2), text(size: 12pt)[游程值], anchor: "east")
  // Run Lengths 行
  let rl_y0 = 370
  let rl_y1 = 414
  for (i, r) in runs.enumerate() {
    draw.rect(P(rx0 + i * rw, rl_y0), P(rx0 + (i + 1) * rw, rl_y1), fill: rgb("#f2f2f2"), stroke: 0.8pt + rgb("#999999"))
    draw.content(P(rx0 + (i + 0.5) * rw, (rl_y0 + rl_y1) / 2), text(size: 11pt)[#(r.at(1))], anchor: "center")
    // 灰色双向箭头表示一一对应
    let cx = rx0 + (i + 0.5) * rw
    draw.line(P(cx, rv_y1 + 8), P(cx, rl_y0 - 8), stroke: 6pt + rgb("#bfbfbf"))
  }
  draw.content(P(170, (rl_y0 + rl_y1) / 2), text(size: 12pt)[游程长度], anchor: "east")
})
