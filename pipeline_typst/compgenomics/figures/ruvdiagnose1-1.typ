// RUV 诊断图 1：左为各样本的标准化后表达箱线图（10 个样本，y 轴 -4..4）；右为 PC1 vs PC2 样本散点。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)

// 绘制一个带须的箱线图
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

  // ============ 左面板：箱线图 ============
  let lx0 = 150
  let lx1 = 660
  let ly0 = 620
  let ly1 = 165
  let lpy(v) = ly0 - v / 9 * (ly0 - ly1) // v ∈ [-4, 5] 显示范围 -4..4
  draw.line(P(lx0, ly0), P(lx1, ly0), P(lx1, ly1), P(lx0, ly1), P(lx0, ly0), stroke: 1.8pt + black)
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(lx0, lpy(v)), P(lx0 - 14, lpy(v)), stroke: 1.8pt + black)
    draw.content(P(lx0 - 24, lpy(v)), text(size: 7.7pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  // 10 个箱线图：(q1, med, q3, lo, hi, 颜色)
  let bps = (
    (-0.15, 0.10, 0.48, -0.5, 0.78, rgb("#3a3a3a")),
    (-0.30, -0.18, 0.12, -0.85, 0.35, black),
    (-0.42, -0.30, 0.02, -0.85, 0.38, black),
    (-0.26, -0.12, 0.16, -0.82, 0.36, black),
    (-0.18, 0.00, 0.38, -0.45, 0.88, black),
    (0.22, 0.48, 0.72, -0.45, 1.20, rgb("#c23a3a")),
    (0.30, 0.55, 0.78, -0.52, 1.32, rgb("#c23a3a")),
    (-0.12, 0.00, 0.12, -0.45, 0.45, black),
    (-0.03, 0.03, 0.10, -0.22, 0.28, black),
    (-0.38, -0.18, 0.06, -0.85, 0.58, black),
  )
  let slot = (lx1 - lx0) / 10
  for (i, (q1, med, q3, lo, hi, col)) in bps.enumerate() {
    boxplot(lx0 + slot * (i + 0.5), 36, q1, med, q3, lo, hi, col)
    if i in (0, 4, 9) {
      let lab = if i == 0 { "CASE_1" } else if i == 4 { "CASE_5" } else { "CTRL_4" }
      draw.content(P(lx0 + slot * (i + 0.5), ly0 + 34), text(size: 7.7pt)[#lab], anchor: "center")
    }
  }

  // ============ 右面板：PC 散点 ============
  let rx0 = 900
  let rx1 = 1410
  let ry0 = 620
  let ry1 = 165
  let rpx(v) = rx0 + (v + 0.55) / 1.1 * (rx1 - rx0)
  let rpy(v) = ry0 - (v + 0.7) / 1.4 * (ry0 - ry1)
  draw.line(P(rx0, ry0), P(rx1, ry0), P(rx1, ry1), P(rx0, ry1), P(rx0, ry0), stroke: 1.8pt + black)
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4) {
    draw.line(P(rpx(v), ry0), P(rpx(v), ry0 + 14), stroke: 1.8pt + black)
    draw.content(P(rpx(v), ry0 + 40), text(size: 7.1pt)[#v], anchor: "center")
  }
  for v in (-0.6, -0.4, -0.2, 0.0, 0.2, 0.4) {
    draw.line(P(rx0, rpy(v)), P(rx0 - 14, rpy(v)), stroke: 1.8pt + black)
    draw.content(P(rx0 - 24, rpy(v)), text(size: 7.1pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  // 样本标签坐标（CASE 黑色，CTRL 红色）
  let labs = (
    (-0.28, 0.52, "CASE_1", black),
    (-0.43, 0.08, "CASE_4", black),
    (-0.43, 0.02, "CASE_2", black),
    (-0.42, -0.01, "CASE_3", black),
    (0.12, 0.24, "CASE_5", black),
    (0.26, 0.42, "CTRL_1", rgb("#c03030")),
    (0.27, 0.38, "CTRL_2", rgb("#c03030")),
    (0.04, -0.28, "CTRL_3", rgb("#c03030")),
    (0.07, -0.35, "CTRL_4", rgb("#c03030")),
    (-0.08, -0.62, "CTRL_5", rgb("#c03030")),
  )
  for (x, y, s, col) in labs {
    draw.content(P(rpx(x), rpy(y)), text(size: 7.4pt, fill: col)[#s], anchor: "center")
  }
  draw.content(P((rx0 + rx1) / 2, 900), text(size: 8.3pt)[PC 1 (27.3%)], anchor: "center")
  draw.content(P(836, (ry0 + ry1) / 2), text(size: 8.3pt, rot(-90deg, reflow: true)[PC 2 (14.38%)]), anchor: "center")
})
