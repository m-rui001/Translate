// 图 C.3 MNIST 数据集中的样例图像（带颜色条）
#set page(width: 11.4cm, height: 10.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 452
#let Hpx = 402
#let u = 11.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let rows = (
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000122033310000",
    "0000000000123333333333200000",
    "0000000033333333331000000000",
    "0000000033333333320000000000",
    "0000000012133300010000000000",
    "0000000000023000000000000000",
    "0000000000023300000000000000",
    "0000000000003300000000000000",
    "0000000000000332100000000000",
    "0000000000000133310000000000",
    "0000000000000003331000000000",
    "0000000000000000133200000000",
    "0000000000000000033300000000",
    "0000000000000002333200000000",
    "0000000000000233333200000000",
    "0000000000013333320000000000",
    "0000000001333332000000000000",
    "0000000333333200000000000000",
    "0000033333331000000000000000",
    "0000133331100000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
    "0000000000000000000000000000",
  )
  let x0 = 42
  let y0 = 38
  let cw = 331 / 28
  let ch = 329 / 28
  let fills = (white, rgb("#bdbdbd"), rgb("#737373"), rgb("#1a1a1a"))
  for (i, row) in rows.enumerate() {
    for j in range(0, 28) {
      let k = int(row.at(j))
      if k > 0 {
        draw.rect(P(x0 + j * cw, y0 + i * ch), P(x0 + (j + 1) * cw, y0 + (i + 1) * ch), fill: fills.at(k), stroke: none)
      }
    }
  }
  // 图像边框
  box-rect(x0, y0, 331, 329, fill: none, stroke-color: ink, thick: 1.6pt)

  // 标题（类别 5）
  lbl(220, 18, [$5$], size: 16pt)

  // x 轴刻度 0,5,…,25
  for k in range(0, 6) {
    let xp = x0 + k * 5 * cw
    seg(xp, y0 + 329, xp, y0 + 336, color: ink, thick: 1.0pt)
    lbl(xp, y0 + 357, [#(k * 5)], size: 12pt)
  }
  // y 轴刻度 0,5,…,25
  for k in range(0, 6) {
    let yp = y0 + k * 5 * ch
    seg(x0 - 6, yp, x0, yp, color: ink, thick: 1.0pt)
    lbl(x0 - 14, yp, [#(k * 5)], size: 12pt)
  }

  // 颜色条（右侧灰度渐变）
  let cbx = 385
  let cby = 38
  let cbw = 14
  let cbh = 329
  for k in range(0, 24) {
    let g = 1 - k / 23
    let col = rgb(int(calc.round(255 * g)), int(calc.round(255 * g)), int(calc.round(255 * g)))
    draw.rect(P(cbx, cby + k * cbh / 24), P(cbx + cbw, cby + (k + 1) * cbh / 24), fill: col, stroke: none)
  }
  box-rect(cbx, cby, cbw, cbh, fill: none, stroke-color: ink, thick: 1.0pt)
  for (k, lab) in ((0, "1.0"), (1, "0.8"), (2, "0.6"), (3, "0.4"), (4, "0.2"), (5, "0.0")) {
    let yp = cby + k * cbh / 5
    seg(cbx + cbw, yp, cbx + cbw + 5, yp, color: ink, thick: 1.0pt)
    lbl(cbx + cbw + 10, yp, lab, size: 12pt, anchor: "west")
  }
})
