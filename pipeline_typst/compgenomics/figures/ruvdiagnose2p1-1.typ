// RUV 诊断图 2（步骤 1）：归一化后箱线图（中位数均接近 0）与去掉异常影响后的 PC1/PC2 样本散点。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)

#let boxplot(cx, width, q1, med, q3, lo, hi, fill) = {
  draw.line(P(cx, lo), P(cx, hi), stroke: 1.8pt + black)
  draw.line(P(cx - width * 0.3, lo), P(cx + width * 0.3, lo), stroke: 1.8pt + black)
  draw.line(P(cx - width * 0.3, hi), P(cx + width * 0.3, hi), stroke: 1.8pt + black)
  draw.rect(P(cx - width / 2, q1), P(cx + width / 2, q3), fill: fill, stroke: 2.6pt + black)
  draw.line(P(cx - width / 2, med), P(cx + width / 2, med), stroke: 3.6pt + black)
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  // 左：箱线图（归一化后几乎为 0）
  let lx0 = 150
  let lx1 = 660
  let ly0 = 620
  let ly1 = 165
  let lpy(v) = ly0 - v / 9 * (ly0 - ly1)
  draw.line(P(lx0, ly0), P(lx1, ly0), P(lx1, ly1), P(lx0, ly1), P(lx0, ly0), stroke: 1.8pt + black)
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(lx0, lpy(v)), P(lx0 - 14, lpy(v)), stroke: 1.8pt + black)
    draw.content(P(lx0 - 24, lpy(v)), text(size: 7.7pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  let bps = (
    (-0.10, -0.02, 0.07, -0.28, 0.24, black),
    (-0.08, 0.00, 0.10, -0.18, 0.30, black),
    (-0.12, 0.00, 0.12, -0.26, 0.34, black),
    (-0.08, 0.02, 0.11, -0.22, 0.30, black),
    (-0.13, 0.01, 0.10, -0.38, 0.28, black),
    (-0.10, 0.01, 0.08, -0.30, 0.26, black),
    (-0.09, 0.01, 0.09, -0.28, 0.30, black),
    (-0.07, 0.00, 0.07, -0.22, 0.22, black),
    (-0.06, 0.00, 0.06, -0.20, 0.18, black),
    (-0.08, 0.00, 0.08, -0.24, 0.26, black),
  )
  let slot = (lx1 - lx0) / 10
  for (i, (q1, med, q3, lo, hi, col)) in bps.enumerate() {
    boxplot(lx0 + slot * (i + 0.5), 36, q1, med, q3, lo, hi, col)
    if i in (0, 4, 9) {
      let lab = if i == 0 { "CASE_1" } else if i == 4 { "CASE_5" } else { "CTRL_4" }
      draw.content(P(lx0 + slot * (i + 0.5), ly0 + 34), text(size: 7.7pt)[#lab], anchor: "center")
    }
  }
  // 右：PC 散点（PC1 74.79%, PC2 10.73%）
  let rx0 = 900
  let rx1 = 1410
  let ry0 = 620
  let ry1 = 165
  let rpx(v) = rx0 + (v + 0.65) / 1.3 * (rx1 - rx0)
  let rpy(v) = ry0 - (v + 0.45) / 1.5 * (ry0 - ry1)
  draw.line(P(rx0, ry0), P(rx1, ry0), P(rx1, ry1), P(rx0, ry1), P(rx0, ry0), stroke: 1.8pt + black)
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4) {
    draw.line(P(rpx(v), ry0), P(rpx(v), ry0 + 14), stroke: 1.8pt + black)
    draw.content(P(rpx(v), ry0 + 40), text(size: 7.1pt)[#v], anchor: "center")
  }
  for v in (-0.2, 0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(rx0, rpy(v)), P(rx0 - 14, rpy(v)), stroke: 1.8pt + black)
    draw.content(P(rx0 - 24, rpy(v)), text(size: 7.1pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  let labs = (
    (-0.45, 0.10, "CASE_1", black),
    (-0.44, 0.02, "CASE_4", black),
    (-0.42, 0.02, "CASE_3", black),
    (-0.41, -0.05, "CASE_2", black),
    (0.28, 0.92, "CASE_5", black),
    (0.22, -0.18, "CTRL_5", rgb("#c03030")),
    (0.28, -0.28, "CTRL_1", rgb("#c03030")),
    (0.20, -0.27, "CTRL_2", rgb("#c03030")),
    (0.30, -0.28, "CTRL_3", rgb("#c03030")),
    (0.24, -0.24, "CTRL_4", rgb("#c03030")),
  )
  for (x, y, s, col) in labs {
    draw.content(P(rpx(x), rpy(y)), text(size: 7.4pt, fill: col)[#s], anchor: "center")
  }
  draw.content(P((rx0 + rx1) / 2, 900), text(size: 8.3pt)[PC 1 (74.79%)], anchor: "center")
  draw.content(P(836, (ry0 + ry1) / 2), text(size: 8.3pt, rot(-90deg, reflow: true)[PC 2 (10.73%)]), anchor: "center")
})
