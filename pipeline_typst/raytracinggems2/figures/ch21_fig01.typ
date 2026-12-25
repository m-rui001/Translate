// ============================================================
// 图 21-1：三组柱状图（反射能量 / 归一化比例）
// 左图 4 根柱：5, 2.8, 0.8, 7.0（y 轴 0–8）；中图 4 根柱：
// 0.3, 0.5, 0.56, 1.0（y 轴 0–1）；右图 4 根堆叠柱（y 轴 0–1）。
// 坐标沿用原图 849×257 像素。
// ============================================================
#set page(width: 849pt, height: 257pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let cols = (rgb(40, 40, 40), rgb(205, 205, 205), rgb(140, 140, 140), rgb(75, 75, 75))

// 坐标轴与 y 轴刻度
#let axes(x0, y0, x1, y1, ymax, nticks) = {
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  for k in range(nticks + 1) {
    let v = ymax * k / nticks
    let y = y0 - (y0 - y1) * v / ymax
    draw.line(P(x0 - 5, y), P(x0, y), stroke: 1pt + black)
    let lab = if ymax > 2 { str(v) } else { str(calc.round(v, digits: 1)) }
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 13pt)[#lab])
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 257), fill: white, stroke: none)

  // ---- 左图 ----
  let x0 = 38; let y0 = 195; let y1 = 30
  axes(x0, y0, 248, y1, 8, 8)
  let vals = (5.0, 2.8, 0.8, 7.0)
  for k in range(4) {
    let bx = 52 + k * 46
    let h = (y0 - y1) * vals.at(k) / 8
    draw.rect(P(bx, y0 - h), P(bx + 32, y0), fill: cols.at(k), stroke: 0.6pt + black)
  }

  // ---- 中图 ----
  let x0 = 310; let y0 = 195; let y1 = 30
  axes(x0, y0, 548, y1, 1.0, 5)
  let vals2 = (0.30, 0.49, 0.56, 1.0)
  for k in range(4) {
    let bx = 326 + k * 52
    let h = (y0 - y1) * vals2.at(k)
    draw.rect(P(bx, y0 - h), P(bx + 38, y0), fill: cols.at(k), stroke: 0.6pt + black)
  }

  // ---- 右图 ----
  let x0 = 585; let y0 = 195; let y1 = 30
  axes(x0, y0, 825, y1, 1.0, 5)
  // 每根柱为堆叠色块（总高 1.0）
  let stacks = (
    ((1.0, 0), (0.0, 0), (0.0, 0), (0.0, 0)),
    ((0.0, 0), (0.74, 1), (0.26, 2), (0.0, 3)),
    ((0.0, 0), (0.0, 1), (0.28, 2), (0.72, 3)),
    ((1.0, 0), (0.0, 1), (0.0, 2), (0.0, 3)),
  )
  // 颜色顺序：堆叠由底到顶使用深色/浅灰/中灰/深灰
  for k in range(4) {
    let bx = 600 + k * 54
    // 第 k 根柱的堆叠定义（自上而下比例）
    let segs = (
      ((0.0, 2), (1.0, 0), (0.0, 1), (0.0, 3)),
      ((0.0, 2), (0.74, 1), (0.26, 2), (0.0, 3)),
      ((0.0, 2), (0.0, 1), (0.28, 2), (0.72, 3)),
      ((1.0, 0), (0.0, 1), (0.0, 3), (0.0, 2)),
    ).at(k)
    let ytop = y1
    for (frac, ci) in segs {
      if frac > 0.001 {
        let hh = (y0 - y1) * frac
        draw.rect(P(bx, ytop), P(bx + 40, ytop + hh), fill: cols.at(ci), stroke: 0.6pt + black)
        ytop += hh
      }
    }
  }

  draw.line(P(14, 240), P(836, 240), stroke: 4pt + rgb(0, 71, 49))
})
