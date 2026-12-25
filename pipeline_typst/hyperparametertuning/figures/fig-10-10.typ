// 图 10.10：表 10.9（DL 模型超参数变量重要性）+ 平行坐标图
#set page(width: 14cm, height: 14cm * 952 / 1433, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1433
#let H = 952
#let u = 14cm / W

// ---- 平行坐标轴换算：11 个轴 x1..x11，值 0..1 ----
#let AX(i) = 274.4 + 74.9 * (i - 1)
#let VY(v) = 770 - v * 362

// 表 10.9 的各列边界与表头
#let colsx = (25, 133, 234, 350, 462, 567, 677, 790, 892, 1008, 1156, 1270, 1402)
#let head = ("$lambda_j$", "units", "epochs", "beta_2", "layers", "lr", "beta_1", "eps", "opt.", "dropoutfact", "dropout", "unitsfact")
#let vals = ("6.04", "1.69", "1.36", "0.63", "0.47", "0.46", "0.42", "0.33", "0.22", "0.19", "0.10")

// 确定性伪随机（仅用于生成浅灰背景轨迹的近似分布）
#let rnd(i, j) = calc.rem(calc.abs(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453), 1.0)

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ================= 表 10.9 =================
  lbl(u, 25, 40, [表 10.9　DL 模型超参数的变量重要性], size: 12.5pt, anchor: "west", weight: "bold")
  // 表格横线
  seg(u, 25, 65, 1402, 65, color: ink, thick: 0.9pt)
  seg(u, 25, 116, 1402, 116, color: ink, thick: 0.9pt)
  seg(u, 25, 190, 1402, 190, color: ink, thick: 0.9pt)
  // 竖线
  for x in colsx { seg(u, x, 65, x, 190, color: ink, thick: 0.7pt) }
  // 表头
  for j in range(0, 12) {
    let cx = (colsx.at(j) + colsx.at(j + 1)) / 2
    lbl(u, cx, 93, head.at(j), size: 9.5pt)
  }
  // 数据行
  lbl(u, 30, 140, [变量], size: 9.5pt, anchor: "west")
  lbl(u, 30, 168, [重要性], size: 9.5pt, anchor: "west")
  for j in range(0, 11) {
    let cx = (colsx.at(j + 1) + colsx.at(j + 2)) / 2
    lbl(u, cx, 142, vals.at(j), size: 9.5pt)
  }

  // ================= 平行坐标图 =================
  // 网格：竖线 11 条；水平线对应 0.0/0.25/0.5/0.75/1.0
  for i in range(1, 12) { seg(u, AX(i), 290, AX(i), 917, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) { seg(u, 229.5, VY(v), 1068.5, VY(v), color: rgb("#EBEBEB"), thick: 0.6pt) }
  rect(u, 229.5, 290, 1068.5, 917, fill: none, color: rgb("#555555"), thick: 1.0pt)

  // 背景灰色轨迹（>=0% 浅灰，>=25% 中灰）
  for i in range(0, 34) {
    let pts = ()
    for j in range(1, 12) {
      let r = rnd(i + 1, j)
      let v = 0
      if j == 1 { v = r }
      else if j == 2 { v = if r < 0.75 { 0.45 + r / 0.75 * 0.55 } else { r } }
      else if j == 3 { v = if r < 0.45 { r * 0.6 } else { 0.55 + (r - 0.45) / 0.55 * 0.45 } }
      else if j == 6 { v = if r < 0.35 { r * 0.3 } else if r < 0.65 { 0.2 + r * 0.2 } else if r < 0.85 { 0.45 + (r - 0.65) * 0.6 } else { 0.7 + (r - 0.85) * 2.0 } }
      else if j == 9 { v = if r < 0.45 { r * 0.2 } else if r < 0.75 { 0.3 + (r - 0.45) * 0.5 } else if r < 0.9 { 0.65 + (r - 0.75) * 1.4 } else { 0.95 + (r - 0.9) * 0.5 } }
      else if j == 10 { v = if r < 0.85 { r * 0.3 } else { 0.95 + (r - 0.85) * 0.4 } }
      else if j == 11 { v = if r < 0.7 { r * 0.7 } else { 0.6 + (r - 0.7) * 1.4 } }
      else { v = r }
      pts.push((AX(j), VY(v)))
    }
    spline(u, pts, color: if calc.rem(i, 3) == 0 { luma(170) } else { luma(215) }, thick: 0.55pt)
  }

  // 高亮黑色轨迹（>=50%）：5 条左右
  let blacks = (
    (0.08, 0.78, 0.98, 0.72, 0.63, 0.50, 0.66, 0.35, 0.34, 0.09, 0.48),
    (0.29, 0.79, 0.99, 0.65, 0.47, 0.50, 0.65, 0.47, 0.00, 0.09, 0.48),
    (0.58, 0.95, 0.99, 0.70, 0.23, 0.50, 0.13, 0.46, 0.33, 0.09, 0.25),
    (0.95, 0.78, 0.99, 0.50, 0.63, 0.50, 0.66, 0.38, 0.01, 0.09, 0.48),
    (0.08, 0.55, 1.00, 0.46, 0.20, 0.50, 0.01, 0.74, 0.33, 0.09, 0.25),
  )
  for vals in blacks {
    let pts = ()
    for j in range(1, 12) { pts.push((AX(j), VY(vals.at(j - 1)))) }
    spline(u, pts, color: luma(40), thick: 0.85pt)
  }
  // 绿色高亮轨迹（>=75%）
  let greens = (
    (0.22, 0.55, 1.00, 0.72, 0.47, 0.50, 0.66, 0.42, 0.00, 0.08, 0.48),
    (0.22, 0.52, 0.97, 0.62, 0.47, 0.50, 0.66, 0.35, 0.02, 0.09, 0.47),
  )
  for vals in greens {
    let pts = ()
    for j in range(1, 12) { pts.push((AX(j), VY(vals.at(j - 1)))) }
    spline(u, pts, color: rgb("#33A02C"), thick: 1.2pt)
  }

  // 各轴上的节点圆点（灰色背景节点）
  for j in range(1, 12) {
    for i in range(0, 14) {
      let r = rnd(i + 50, j)
      let v = if j == 2 { 0.45 + r * 0.55 } else if j == 9 { if r < 0.6 { r * 0.25 } else { 0.9 + (r - 0.6) * 0.3 } } else if j == 10 { if r < 0.85 { r * 0.3 } else { 0.95 } } else { r }
      circ(u, AX(j), VY(v), 4.6, fill: rgb(185, 185, 185, 55%), color: none)
    }
  }
  // 黑色节点
  for vals in blacks {
    for j in range(1, 12) { circ(u, AX(j), VY(vals.at(j - 1)), 5.2, fill: luma(45), color: none) }
  }
  // 绿色节点
  for vals in greens {
    for j in range(1, 12) { circ(u, AX(j), VY(vals.at(j - 1)), 5.2, fill: rgb("#33A02C"), color: none) }
  }

  // 轴标题与刻度标签
  for j in range(1, 12) { lbl(u, AX(j), 942, [x#j], size: 9.5pt) }
  for (v, s) in ((1.0, "1.0"), (0.5, "0.5"), (0.0, "0.0")) { lbl(u, 210, VY(v), s, size: 9pt, anchor: "east") }
  lbl(u, 145, 600, [值], size: 10pt, rot: -90deg)

  // 图例 bestPercent
  lbl(u, 1128, 518, [最佳百分比], size: 11pt, anchor: "west")
  let ly = (562, 600, 638, 676)
  let lc = (luma(220), luma(175), luma(55), rgb("#33A02C"))
  let lt = ("$>=$0%", "$>=$25%", "$>=$50%", "$>=$75%")
  for k in range(0, 4) {
    circ(u, 1140, ly.at(k), 5.2, fill: lc.at(k), color: none)
    lbl(u, 1168, ly.at(k), lt.at(k), size: 9.5pt, anchor: "west")
  }
})
