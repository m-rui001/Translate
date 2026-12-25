// 基因表达聚类热图（10 个样本：CTRL_2..CTRL_3 与 CASE_2..CASE_5，按行/列聚类，色标 -2..2）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 蓝-浅黄-红色带
#let cmap(v) = {
  let t = calc.max(-1, calc.min(1, v / 2.2))
  let pal = (rgb("#2b4f9e"), rgb("#4f7fc4"), rgb("#8fb2de"), rgb("#c6d8ec"), rgb("#e8ecdf"), rgb("#fff2a8"), rgb("#ffe070"), rgb("#ffb030"), rgb("#e86020"), rgb("#c01010"))
  let idx = int(calc.floor((t + 1) / 2 * 9 + 0.5))
  pal.at(calc.max(0, calc.min(9, idx)))
}
#let samples = ("CTRL_2", "CTRL_4", "CTRL_5", "CTRL_1", "CTRL_3", "CASE_2", "CASE_1", "CASE_4", "CASE_3", "CASE_5")
// 经典“双块”表达模式：左下 CTRL 高、右上 CASE 高，附加条带噪声
#let cell(x, y) = {
  // y: 0..59，行从上到下
  let block = if y < 32 {
    // 上半部分：CASE 高、CTRL 低
    if x >= 5 { 0.75 } else { -0.35 }
  } else {
    // 下半部分：CTRL 高、CASE 低，并带交替条带
    if x < 5 { 0.6 } else { -0.3 }
  }
  let band = 0.5 * calc.sin(y * 0.55 + (if x < 5 { 0 } else { 1.6 }))
  let v = block + band + (rnd(x * 19 + y * 5, 3) - 0.5) * 1.3
  if rnd(x * 7 + y * 11, 9) > 0.93 { v = v + 1.6 }
  if rnd(x * 11 + y * 3, 13) < 0.07 { v = v - 1.5 }
  v
}
#let nrow = 60

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 热图：x 150..730（每列 58），y 150..810（每行 11）
  let hx0 = 150
  let hx1 = 730
  let hy0 = 150
  let hy1 = 810
  let cw = (hx1 - hx0) / 10
  let ch = (hy1 - hy0) / nrow
  for x in range(10) {
    for y in range(nrow) {
      draw.rect(P(hx0 + x * cw, hy0 + y * ch), P(hx0 + (x + 1) * cw, hy0 + (y + 1) * ch), fill: cmap(cell(x, y)), stroke: none)
    }
  }
  // 网格白线
  for x in range(11) {
    draw.line(P(hx0 + x * cw, hy0), P(hx0 + x * cw, hy1), stroke: 0.8pt + rgb("#ffffff").transparentize(55%))
  }
  for y in range(0, 16).map(k => k * 4) {
    draw.line(P(hx0, hy0 + y * ch), P(hx1, hy0 + y * ch), stroke: 0.8pt + rgb("#ffffff").transparentize(40%))
  }
  // 列标签
  for (i, s) in samples.enumerate() {
    draw.content(P(hx0 + (i + 0.55) * cw, hy1 + 12), text(size: 9.2pt, rot(-90deg, reflow: true)[#s]), anchor: "west")
  }
  // 顶部列聚类树
  let lx(i) = hx0 + (i + 0.5) * cw
  let yy = 146
  // 左簇：0..4
  draw.line(P(lx(0), 122), P(lx(0), 100), P(lx(1), 100), P(lx(1), 122), stroke: 1.6pt + black)
  draw.line(P(lx(2), 122), P(lx(2), 92), P(lx(3), 92), P(lx(3), 122), stroke: 1.6pt + black)
  draw.line(P(lx(3), 92), P(lx(3), 84), P(lx(4), 84), P(lx(4), 122), stroke: 1.6pt + black)
  draw.line(P((lx(0) + lx(1)) / 2, 100), P((lx(0) + lx(1)) / 2, 60), P((lx(2) + lx(3) + 0) / 2 - 20, 60), P((lx(2) + lx(3)) / 2 - 20, 84), stroke: 1.6pt + black)
  draw.line(P((lx(2) + lx(3)) / 2 - 20, 84), P((lx(2) + lx(3)) / 2 - 20, 60), P(lx(3) - 1, 60), P(lx(3) - 1, 80), stroke: 1.6pt + black)
  // 右簇：5..9
  draw.line(P(lx(5), 122), P(lx(5), 104), P(lx(6), 104), P(lx(6), 122), stroke: 1.6pt + black)
  draw.line(P(lx(7), 122), P(lx(7), 98), P(lx(8), 98), P(lx(8), 122), stroke: 1.6pt + black)
  draw.line(P(lx(8), 98), P(lx(8), 84), P(lx(9), 84), P(lx(9), 122), stroke: 1.6pt + black)
  draw.line(P((lx(5) + lx(6)) / 2, 104), P((lx(5) + lx(6)) / 2, 64), P((lx(7) + lx(9)) / 2 - 10, 64), P((lx(7) + lx(8)) / 2, 80), stroke: 1.6pt + black)
  // 顶部合并
  draw.line(P((lx(1) + lx(3)) / 2, 60), P((lx(1) + lx(3)) / 2, 26), P((lx(6) + lx(8)) / 2, 26), P((lx(6) + lx(8)) / 2, 64), stroke: 1.6pt + black)

  // 左侧行聚类树（示意：左侧若干合并水平线）
  for (k, ytop, ybot) in ((0, 150, 300), (1, 300, 420), (2, 420, 560), (3, 560, 720), (4, 720, 810)) {
    let xm = 104 - 14 * (calc.rem(k, 2))
    draw.line(P(hx0, ytop), P(xm, ytop), P(xm, ybot), P(hx0, ybot), stroke: 1.6pt + black)
  }
  draw.line(P(104, 150), P(70, 150), P(70, 300), P(104, 300), stroke: 1.6pt + black)
  draw.line(P(90, 300), P(58, 300), P(58, 560), P(90, 560), stroke: 1.6pt + black)
  draw.line(P(70, 420), P(40, 420), P(40, 810), P(104, 810), stroke: 1.6pt + black)
  draw.line(P(58, 300), P(20, 300), P(20, 560), P(58, 560), stroke: 1.6pt + black)
  draw.line(P(20, 420), P(6, 420), P(6, 720), P(104, 720), stroke: 1.6pt + black)

  // 右侧色标
  let cx = 800
  let cy0 = 160
  let cy1 = 600
  let nseg = 30
  for k in range(nseg) {
    let v = 2.2 - 4.4 * k / nseg
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / nseg), P(cx + 38, cy0 + (k + 1) * (cy1 - cy0) / nseg), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((2, "2"), (1, "1"), (0, "0"), (-1, "-1"), (-2, "-2")) {
    let yy = cy0 + (2.2 - v) / 4.4 * (cy1 - cy0)
    draw.content(P(cx + 62, yy), text(size: 12.0pt)[#s], anchor: "west")
  }
})
