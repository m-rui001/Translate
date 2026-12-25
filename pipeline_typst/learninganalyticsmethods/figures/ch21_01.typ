// 图 21.1：两个探索性因子分析（EFA）模型对比（左：三因子相关并含 F2→F3 路径；右：F1→F3 单向箭头）
// 原图 932×412 px；灰色虚线框标出因子簇，蓝色点线圆角框标出因子间关系区域。
#import "/figures/ch1922_util.typ": *
#let W = 932
#let H = 412
#let u = 13.2cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 6pt, fill: INK)
#let G = rgb("#7a7a7a")
#let DASH = rgb("#b8b8b8")
#let BLUE = rgb("#6f8fd4")

#let path(P, x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 1.05pt + G, mark: (end: "stealth", fill: G, scale: 0.45))
}
#let box(P, u, cx, cy, w, h, lab) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: white, stroke: 1pt + G)
  draw.content(P(cx, cy), text(font: "Arial", size: 7pt, style: "italic", lab), padding: 0pt)
}
#let eps(P, u, cx, cy, r, lab, loop-top: true) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1pt + G)
  draw.content(P(cx, cy), text(font: "Arial", size: 6.2pt, style: "italic", lab), padding: 0pt)
  if loop-top {
    draw.bezier(
      P(cx - r * 0.5, cy - r * 0.9), P(cx + r * 0.5, cy - r * 0.9), P(cx, cy - r * 2.1),
      stroke: 1pt + G, mark: (end: "stealth", fill: G, scale: 0.4),
    )
  }
}
#let factor(P, u, cx, cy, lab, loop: "top") = {
  ELL(P, u, cx, cy, 40, 22, fill: white, stroke: 1pt + G)
  T(P, cx, cy, lab, size: 8pt)
  if loop == "top" {
    draw.bezier(
      P(cx - 12, cy - 21), P(cx + 12, cy - 21), P(cx, cy - 35),
      stroke: 1pt + G, mark: (end: "stealth", fill: G, scale: 0.4),
    )
  } else {
    draw.bezier(
      P(cx - 12, cy + 21), P(cx + 12, cy + 21), P(cx, cy + 35),
      stroke: 1pt + G, mark: (end: "stealth", fill: G, scale: 0.4),
    )
  }
}

// 绘制一个模型：ox 为水平偏移，left 为 true 时带 F2→F3 与 F1↔F3，否则为 F1→F3 单向
#let model(ox, left: true) = {
  // 虚线框（顶层因子组 + 两个局部因子组）
  draw.rect(P(ox + 108, 184), P(ox + 362, 10), fill: none, stroke: (paint: DASH, thickness: 0.9pt, dash: "dashed"))
  draw.rect(P(ox + 8, 404), P(ox + 232, 200), fill: none, stroke: (paint: DASH, thickness: 0.9pt, dash: "dashed"))
  draw.rect(P(ox + 240, 404), P(ox + 466, 200), fill: none, stroke: (paint: DASH, thickness: 0.9pt, dash: "dashed"))
  // 蓝色点线圆角框（因子关系区域）
  draw.rect(P(ox + 82, 282), P(ox + 398, 118), fill: none, stroke: (paint: BLUE, thickness: 1.1pt, dash: "dotted"), radius: 5 * u)
  // 因子
  factor(P, u, ox + 234.5, 155, "Factor 2", loop: "bottom")
  factor(P, u, ox + 132, 253, "Factor 1", loop: "top")
  factor(P, u, ox + 352, 253, "Factor 3", loop: "top")
  // 顶部指标 X6,X5,X4 与误差 ε6,ε5,ε4
  for (i, cx) in (147, 234.5, 321).enumerate() {
    box(P, u, ox + cx, 72, 45, 33, ("X₆", "X₅", "X₄").at(i))
    eps(P, u, ox + cx, 31, 14, ("ε₆", "ε₅", "ε₄").at(i))
    path(P, ox + cx, 46, ox + cx, 54.5)
    path(P, ox + cx, 133, ox + cx, 88.5)
  }
  // 底部指标 X1–X3 / X7–X9 与误差
  let bx = (31.5, 118.5, 205.5, 268.5, 355.5, 442.5)
  let blabs = ("X₁", "X₂", "X₃", "X₇", "X₈", "X₉")
  let elabs = ("ε₁", "ε₂", "ε₃", "ε₇", "ε₈", "ε₉")
  for i in range(6) {
    box(P, u, ox + bx.at(i), 340, 46, 33, blabs.at(i))
    eps(P, u, ox + bx.at(i), 388, 14, elabs.at(i))
    path(P, ox + bx.at(i), 373, ox + bx.at(i), 356.5)
  }
  // 因子 → 指标
  path(P, ox + 212, 138, ox + 147, 89)
  path(P, ox + 234.5, 133, ox + 234.5, 89)
  path(P, ox + 258, 138, ox + 321, 89)
  path(P, ox + 132, 275, ox + 31.5, 323.5)
  path(P, ox + 132, 275, ox + 118.5, 323.5)
  path(P, ox + 132, 275, ox + 205.5, 323.5)
  path(P, ox + 352, 275, ox + 268.5, 323.5)
  path(P, ox + 352, 275, ox + 355.5, 323.5)
  path(P, ox + 352, 275, ox + 442.5, 323.5)
  // 因子间路径
  path(P, ox + 207, 172, ox + 164, 234)
  if left {
    path(P, ox + 262, 172, ox + 318, 234)
    // F1 ↔ F3 双向箭头
    draw.line(P(ox + 172, 253), P(ox + 312, 253), stroke: 1pt + G, mark: (start: "stealth", end: "stealth", fill: G, scale: 0.45))
  } else {
    // F1 → F3 单向箭头
    draw.line(P(ox + 172, 253), P(ox + 312, 253), stroke: 1pt + G, mark: (end: "stealth", fill: G, scale: 0.45))
  }
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  model(0, left: true)
  model(457, left: false)
})
