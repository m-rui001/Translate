// 图 20.2 / 20.3：两因子验证性因子分析（CFA）路径图
// 原图 808×332 px；Factor 1 实线载荷到 X1–X3，Factor 2 虚线载荷到 X4–X6，两因子间弧线双箭头相关。
#import "/figures/ch1922_util.typ": *
#let W = 808
#let H = 332
#let u = 12.8cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: INK)
#let G = rgb("#808080")

#let path(P, x1, y1, x2, y2, dashed: false) = {
  let st = if dashed { (paint: G, thickness: 1.1pt, dash: "dashed") } else { 1.1pt + G }
  draw.line(P(x1, y1), P(x2, y2), stroke: st, mark: (end: "stealth", fill: G, scale: 0.5))
}
#let indicator(P, u, cx, cy, w, h, lab) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: white, stroke: 1.1pt + G)
  draw.content(P(cx, cy), text(font: "Arial", size: 9pt, style: "italic", lab), padding: 0pt)
}
#let err(P, u, cx, cy, r, lab) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.1pt + G)
  draw.content(P(cx, cy), text(font: "Arial", size: 8.5pt, style: "italic", lab), padding: 0pt)
  draw.bezier(
    P(cx - r * 0.45, cy + r * 0.85), P(cx + r * 0.45, cy + r * 0.85), P(cx, cy + r * 1.9),
    stroke: 1.1pt + G, mark: (end: "stealth", fill: G, scale: 0.42),
  )
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 两个因子椭圆
  ELL(P, u, 190, 76, 60, 29, fill: white, stroke: 1.1pt + G)
  ELL(P, u, 619, 76, 60, 29, fill: white, stroke: 1.1pt + G)
  T(P, 190, 76, "Factor 1", size: 10pt)
  T(P, 619, 76, "Factor 2", size: 10pt)
  // 指标方框与误差圆
  let xs = (50, 190, 330, 469, 619, 762)
  for i in range(6) {
    indicator(P, u, xs.at(i), 214, 73, 50, ("X₁", "X₂", "X₃", "X₄", "X₅", "X₆").at(i))
    err(P, u, xs.at(i), 282, 21, ("ε₁", "ε₂", "ε₃", "ε₄", "ε₅", "ε₆").at(i))
    path(P, xs.at(i), 261, xs.at(i), 240)
  }
  // Factor 1 → X1–X3（实线）
  path(P, 190, 104, 50, 189)
  path(P, 190, 104, 190, 189)
  path(P, 190, 104, 330, 189)
  // Factor 2 → X4–X6（虚线）
  path(P, 619, 104, 469, 189, dashed: true)
  path(P, 619, 104, 619, 189, dashed: true)
  path(P, 619, 104, 762, 189, dashed: true)
  // 两因子间相关（上方弧线双箭头）
  draw.bezier(
    P(247, 55), P(562, 55), P(340, -10), P(470, -10),
    stroke: 1.1pt + G, mark: (start: "stealth", end: "stealth", fill: G, scale: 0.5),
  )
})
