// 样本相关性矩阵热图（16×16，带行列聚类树与 matrix_1 色标）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
// 16 个样本（行列顺序一致）
#let names = (
  "SMC3_r2", "CTCF_r1", "CTCF_r2", "SMC3_r1",
  "Input_r5", "Input_r4", "Input_r1", "Input_r3", "Input_r2",
  "ZNF143_r2", "ZNF143_r1", "H3K4me1", "H3K4me3", "H3K36me3", "H3K27me3",
)
#let n = names.len()
// 热图颜色：-1..1，蓝 -> 白 -> 红
#let cmap(v) = {
  let t = calc.max(-1, calc.min(1, v))
  let palette = (
    rgb("#2a56b0"), rgb("#4a78c8"), rgb("#7fa8e0"), rgb("#b8d0f0"), rgb("#e8f0f8"),
    rgb("#ffffff"), rgb("#fff0a0"), rgb("#ffe080"), rgb("#ffc050"), rgb("#ff9020"), rgb("#e83010"),
  )
  let idx = int(calc.floor((t + 1) / 2 * 10 + 0.5))
  palette.at(calc.max(0, calc.min(10, idx)))
}
// 相关性：同组（前 4 为 CTCF/SMC3，5-11 Input/ZNF，12-15 组蛋白修饰）较高，跨组较低
#let corr(i, j) = {
  let g1 = if i < 4 { 0 } else if i < 10 { 1 } else { 2 }
  let g2 = if j < 4 { 0 } else if j < 10 { 1 } else { 2 }
  if i == j { 1.0 }
  else if g1 == g2 { 0.68 + (rnd(i * 17 + j, 1) - 0.5) * 0.3 }
  else { 0.45 + (rnd(i * 13 + j * 7, 2) - 0.5) * 0.45 }
}
// 特定浅蓝/白块修正（ZNF143 与 Input 行）
#let corr0 = corr
#let corr(i, j) = {
  let base = corr0(i, j)
  if (i == 9 or i == 10) and (j >= 4 and j <= 8) { base = 0.12 + 0.15 * rnd(i + j, 3) }
  if (i == 14 or i == 15) and j < 9 { base = 0.35 + 0.15 * rnd(i + j, 4) }
  base
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 热图区域：x 92..600，每格 31.75px；y 86..600
  let hx = 92
  let hy = 86
  let cell = 31.9
  for i in range(n) {
    for j in range(n) {
      draw.rect(P(hx + j * cell, hy + i * cell), P(hx + (j + 1) * cell, hy + (i + 1) * cell), fill: cmap(corr(i, j)), stroke: none)
    }
  }
  // 右侧行名
  for (i, s) in names.enumerate() {
    draw.content(P(hx + n * cell + 12, hy + (i + 0.5) * cell), text(size: 8.9pt)[#s], anchor: "west")
  }
  // 底部列名（旋转 90°，从下向上）
  for (j, s) in names.enumerate() {
    draw.content(P(hx + (j + 0.5) * cell, hy + n * cell + 10), text(size: 8.9pt, rot(-90deg, reflow: true)[#s]), anchor: "west")
  }

  // ===== 顶部列聚类树 =====
  let yy = 82
  // 左右两个大簇（前 4 列 vs 其余）以及内部小枝，用简单的分层折线表示
  let leaf(j) = hx + (j + 0.5) * cell
  // 相邻叶合并辅助
  let join(a, b, y1, y2) = {
    draw.line(P(leaf(a), y1), P(leaf(a), y2), P(leaf(b), y2), P(leaf(b), y1), stroke: 1.6pt + black)
  }
  let mid(a, b) = (leaf(a) + leaf(b)) / 2
  // 第 1-4 列
  join(0, 1, yy, 40)
  let c01 = mid(0, 1)
  join(2, 3, yy, 44)
  let c23 = mid(2, 3)
  draw.line(P(c01, 40), P(c01, 24), P(c23, 24), P(c23, 44), stroke: 1.6pt + black)
  let c03 = (c01 + c23) / 2
  // 第 5-11 列（5..10）合并
  join(4, 5, yy, 56)
  let c45 = mid(4, 5)
  join(6, 7, yy, 52)
  let c67 = mid(6, 7)
  join(8, 9, yy, 60)
  let c89 = mid(8, 9)
  draw.line(P(c45, 56), P(c45, 36), P(c67, 36), P(c67, 52), stroke: 1.6pt + black)
  draw.line(P(c89, 60), P(c89, 48), P(c45, 48), P(c45, 56), stroke: 1.6pt + black)
  let c49 = (c45 + c89) / 2
  draw.line(P(c49, 36), P(c49, 14), P(leaf(10), 14), P(leaf(10), yy), stroke: 1.6pt + black)
  // 第 12-15 列
  join(11, 12, yy, 62)
  let c1112 = mid(11, 12)
  join(13, 14, yy, 66)
  let c1314 = mid(13, 14)
  draw.line(P(c1112, 62), P(c1112, 50), P(c1314, 50), P(c1314, 66), stroke: 1.6pt + black)
  let c1114 = (c1112 + c1314) / 2
  draw.line(P(c1114, 50), P(leaf(10), 50), stroke: 1.6pt + black)
  draw.line(P((c03 + c49) / 2, 24), P((c03 + c49) / 2, 6), P(c1114, 6), P(c1114, 50), stroke: 1.6pt + black)

  // ===== 左侧行聚类树 =====
  let xx = 88
  // 逐行连接到 dendrogram 主干（按 15 行分组）
  // 第 1-4 行
  draw.line(P(xx, hy + 0.5 * cell), P(64, hy + 0.5 * cell), P(64, hy + 2.5 * cell), P(xx, hy + 2.5 * cell), stroke: 1.6pt + black)
  draw.line(P(64, hy + 2.5 * cell), P(52, hy + 2.5 * cell), P(52, hy + 4.2 * cell), P(48, hy + 4.2 * cell), stroke: 1.6pt + black)
  // 第 5-9 行（Input）
  for k in (4, 5, 6, 7, 8) {
    draw.line(P(xx, hy + (k + 0.5) * cell), P(70, hy + (k + 0.5) * cell), stroke: 1.6pt + black)
  }
  draw.line(P(70, hy + 4.5 * cell), P(70, hy + 8.5 * cell), stroke: 1.6pt + black)
  draw.line(P(70, hy + 6.5 * cell), P(58, hy + 6.5 * cell), P(58, hy + 28.1), stroke: 1.6pt + black)
  // 第 10-15 行
  draw.line(P(xx, hy + 9.5 * cell), P(74, hy + 9.5 * cell), P(74, hy + 10.5 * cell), P(xx, hy + 10.5 * cell), stroke: 1.6pt + black)
  for k in (11, 12, 13, 14) {
    draw.line(P(xx, hy + (k + 0.5) * cell), P(68, hy + (k + 0.5) * cell), stroke: 1.6pt + black)
  }
  draw.line(P(68, hy + 11.5 * cell), P(68, hy + 14.5 * cell), stroke: 1.6pt + black)
  draw.line(P((52 + 58) / 2, 300), P(40, 300), P(40, 200), P(48, 200), stroke: 1.6pt + black)
  draw.line(P(40, 300), P(40, 550), P(68, 550), P(68, hy + 11.5 * cell), stroke: 1.6pt + black)
  draw.line(P(40, 400), P(74, 400), P(74, hy + 10.5 * cell), stroke: 1.6pt + black)

  // ===== 右侧图例 =====
  draw.content(P(742, 420), text(size: 8.9pt, weight: "bold")[matrix_1], anchor: "west")
  // 垂直色标：+1 红, 0 白, -1 蓝
  let cx = 760
  let cy0 = 460
  let cy1 = 760
  let nseg = 24
  for k in range(nseg) {
    let v = 1 - 2 * k / nseg
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / nseg), P(cx + 34, cy0 + (k + 1) * (cy1 - cy0) / nseg), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((1, "1"), (0.5, "0.5"), (0, "0"), (-0.5, "-0.5"), (-1, "-1")) {
    let yy = cy0 + (1 - v) / 2 * (cy1 - cy0)
    draw.content(P(cx + 44, yy), text(size: 7.4pt)[#s], anchor: "west")
  }
})
