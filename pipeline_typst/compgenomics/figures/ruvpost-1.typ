// 样本聚类热图：10 个样本（CASE_1..5, CTRL_1..5）的基因表达聚类，含列/行树状图、分组与来源注释条及图例。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))

// 颜色映射：值域 -2.5..2.5，蓝 -> 浅黄 -> 红
#let cmap(v) = {
  let t = calc.max(-1, calc.min(1, v / 2.5))
  // 离散 11 级蓝-浅黄-红色带
  let palette = (
    rgb("#2a56b0"), rgb("#4a78c8"), rgb("#7fa8e0"), rgb("#b8d0f0"), rgb("#e8f0f8"),
    rgb("#ffffff"), rgb("#fff0a0"), rgb("#ffe080"), rgb("#ffc050"), rgb("#ff9020"), rgb("#e83010"),
  )
  let idx = int(calc.floor((t + 1) / 2 * 10 + 0.5))
  palette.at(calc.max(0, calc.min(10, idx)))
}
// 计算 10 样本 × 30 行的热图矩阵（以样本组模式 + 条带噪声构成）
#let ncol = 10
#let nrow = 30
#let cell(x, y) = {
  // 每列表现模式：CASE 与 CTRL 在两个主块上相反
  let base = if x < 5 { -0.35 } else { 0.35 }
  let rowblock = if y < 8 { 1.4 } else if y < 14 { -0.8 } else if y < 20 { 0.6 } else { -0.3 }
  let sign = if x < 5 { 1 } else { -1 }
  let noise = (rnd(x * 31 + y * 7, 5) - 0.5) * 2.4
  let v = base + sign * rowblock * 0.9 + noise
  // 让少数单元格形成显著红/蓝块
  if rnd(x * 13 + y * 19, 11) > 0.9 { v = v + 2.5 }
  if rnd(x * 17 + y * 3, 23) < 0.1 { v = v - 2.5 }
  v
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 920), fill: white, stroke: none)

  // 热图区域：列 x 从 140 到 820（每列 68），行 y 从 190 到 820（每行 21）
  let hx0 = 140
  let hx1 = 820
  let hy0 = 190
  let hy1 = 820
  let cw = (hx1 - hx0) / ncol
  let ch = (hy1 - hy0) / nrow
  for x in range(ncol) {
    for y in range(nrow) {
      let v = cell(x, y)
      draw.rect(P(hx0 + x * cw, hy0 + y * ch), P(hx0 + (x + 1) * cw, hy0 + (y + 1) * ch), fill: cmap(v), stroke: none)
    }
  }
  // 组间白色分隔线
  draw.line(P(hx0 + 5 * cw, hy0), P(hx0 + 5 * cw, hy1), stroke: 8pt + white)

  // 顶部注释条
  // group 条（CASE 青绿 / CTRL 紫）
  for x in range(ncol) {
    let col = if x < 5 { rgb("#00c8c8") } else { rgb("#c070f0") }
    draw.rect(P(hx0 + x * cw, 138), P(hx0 + (x + 1) * cw, 164), fill: col, stroke: none)
  }
  // source_name 条（EHF_overexpression 绿 / Empty_Vector 红）
  for x in range(ncol) {
    let col = if x < 5 { rgb("#6ab82e") } else { rgb("#ff5a5a") }
    draw.rect(P(hx0 + x * cw, 166), P(hx0 + (x + 1) * cw, 192), fill: col, stroke: none)
  }
  // 注释条右侧标签
  draw.content(P(824, 148), text(size: 6.5pt, weight: "bold")[分组], anchor: "west")
  draw.content(P(824, 182), text(size: 6.5pt, weight: "bold")[来源名称], anchor: "west")

  // 顶部样本聚类树（示意图：左侧 5 列与右侧 5 列各成一枝）
  let dend(y) = {
    let xs = range(10).map(i => hx0 + (i + 0.5) * cw)
    // 底部连接线
    for (a, b) in ((0, 1), (1, 2), (2, 3), (3, 4), (5, 6), (6, 7), (7, 8), (8, 9)) {
      let ya = 92
      let mid = (xs.at(a) + xs.at(b)) / 2
      draw.line(P(xs.at(a), 128), P(xs.at(a), ya), P(xs.at(b), ya), P(xs.at(b), 128), stroke: 1.8pt + black)
    }
    // 合并小簇
    draw.line(P((xs.at(0) + xs.at(1)) / 2, 92), P((xs.at(0) + xs.at(1)) / 2, 74), P((xs.at(2) + xs.at(3)) / 2, 74), P((xs.at(2) + xs.at(3)) / 2, 92), stroke: 1.8pt + black)
    draw.line(P(xs.at(2), 92), P(xs.at(2), 62), P(xs.at(4), 62), P(xs.at(4), 92), stroke: 1.8pt + black)
    draw.line(P(xs.at(5), 92), P(xs.at(5), 80), P(xs.at(6), 80), P(xs.at(6), 92), stroke: 1.8pt + black)
    draw.line(P(xs.at(7), 92), P(xs.at(7), 70), P(xs.at(8), 70), P(xs.at(8), 92), stroke: 1.8pt + black)
    draw.line(P((xs.at(7) + xs.at(8)) / 2, 70), P((xs.at(7) + xs.at(8)) / 2, 56), P(xs.at(9), 56), P(xs.at(9), 92), stroke: 1.8pt + black)
    draw.line(P(xs.at(1), 74), P(xs.at(1), 40), P(xs.at(3), 40), P(xs.at(3), 62), stroke: 1.8pt + black)
    draw.line(P(xs.at(6), 80), P(xs.at(6), 34), P(xs.at(8), 34), P(xs.at(8), 56), stroke: 1.8pt + black)
    // 合并左右两大簇
    draw.line(P(xs.at(2), 40), P(xs.at(2), 20), P(xs.at(7), 20), P(xs.at(7), 34), stroke: 1.8pt + black)
  }
  dend(0)

  // 左侧行聚类树（示意：每 2-3 行合并成小枝）
  for y in range(0, 15).map(k => k * 2) {
    let ya = hy0 + (y + 0.5) * ch
    let yb = hy0 + (calc.min(y + 1, nrow - 1) + 0.5) * ch
    let xm = 110 - 10 * (calc.rem(y, 5))
    draw.line(P(136, ya), P(xm, ya), P(xm, yb), P(136, yb), stroke: 1.5pt + black)
  }
  for k in range(5) {
    let ya = hy0 + k * 6 * ch
    let yb = hy0 + calc.min((k + 1) * 6, nrow) * ch
    draw.line(P(110 - 10 * (calc.rem(k, 5)), ya), P(70 + k * 5, ya), P(70 + k * 5, yb), P(110 - 10 * (calc.rem(k, 5)), yb), stroke: 1.5pt + black)
  }
  draw.line(P(70, hy0), P(48, hy0), P(48, hy1), P(70, hy1), stroke: 1.5pt + black)

  // 底部样本名（旋转 90 度）
  let names = ("CASE_1", "CASE_4", "CASE_3", "CASE_2", "CASE_5", "CTRL_4", "CTRL_1", "CTRL_3", "CTRL_2", "CTRL_5")
  for (x, s) in names.enumerate() {
    draw.content(P(hx0 + (x + 0.5) * cw + 6, hy1 + 66), text(size: 6.2pt, rot(-90deg, reflow: true)[#s]), anchor: "center")
  }

  // 右侧色标与图例
  let lx = 860
  // 色标（-2..2）
  let nseg = 24
  for k in range(nseg) {
    let v = 2.5 - k * 5.0 / nseg
    draw.rect(P(1010, 140 + k * 15), P(1032, 140 + (k + 1) * 15), fill: cmap(v), stroke: none)
  }
  for (v, yy) in ((2, 150), (1, 220), (0, 290), (-1, 360), (-2, 430)) {
    draw.content(P(1038, yy), text(size: 5.9pt)[#v], anchor: "west")
  }
  draw.content(P(1020, 130), text(size: 5.9pt)[2], anchor: "center")
  draw.content(P(1020, 470), text(size: 5.9pt)[-2], anchor: "center")
  // group 图例
  draw.content(P(1090, 180), text(size: 6.8pt, weight: "bold")[分组], anchor: "west")
  draw.rect(P(1090, 200), P(1120, 232), fill: rgb("#00c8c8"), stroke: none)
  draw.content(P(1128, 208), text(size: 6.2pt)[CASE], anchor: "west")
  draw.rect(P(1090, 246), P(1120, 278), fill: rgb("#c070f0"), stroke: none)
  draw.content(P(1128, 254), text(size: 6.2pt)[CTRL], anchor: "west")
  // source_name 图例
  draw.content(P(1090, 360), text(size: 6.8pt, weight: "bold")[来源名称], anchor: "west")
  draw.rect(P(1090, 380), P(1120, 412), fill: rgb("#6ab82e"), stroke: none)
  draw.content(P(1128, 388), text(size: 6.2pt)[EHF 过表达], anchor: "west")
  draw.rect(P(1090, 426), P(1120, 458), fill: rgb("#ff5a5a"), stroke: none)
  draw.content(P(1128, 434), text(size: 6.2pt)[空载体], anchor: "west")
})
