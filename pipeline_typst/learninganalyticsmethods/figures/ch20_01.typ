// 图 20.1：单因子验证性因子分析（CFA）路径图（因子 → 3 个指标，含测量误差与自环）
// 原图 382×310 px；灰线为因子载荷与误差路径，方形为观测指标，圆形为误差项。
#import "/figures/ch1922_util.typ": *
#let W = 382
#let H = 310
#let u = 11.0cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: INK)
#let G = rgb("#808080")

// SEM 箭头/路径（灰色细线 + 小箭头）
#let path(P, x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: 1.1pt + G, mark: (end: "stealth", fill: G, scale: 0.5))
}
// 观测指标方框
#let indicator(P, u, cx, cy, w, h, lab) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: white, stroke: 1.1pt + G)
  draw.content(P(cx, cy), text(font: "Arial", size: 9.5pt, style: "italic", lab), padding: 0pt)
}
// 误差圆 + 标签 + 底部自环（带箭头）
#let err(P, u, cx, cy, r, lab) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 1.1pt + G)
  draw.content(P(cx, cy), text(font: "Arial", size: 9pt, style: "italic", lab), padding: 0pt)
  // 底部自环
  draw.bezier(
    P(cx - r * 0.45, cy + r * 0.85), P(cx + r * 0.45, cy + r * 0.85), P(cx, cy + r * 1.95),
    stroke: 1.1pt + G, mark: (end: "stealth", fill: G, scale: 0.45),
  )
}

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 因子椭圆
  ELL(P, u, 191, 55, 61, 31, fill: white, stroke: 1.1pt + G)
  T(P, 191, 55, "Factor", size: 10pt)
  // 指标方框
  let xs = (47, 191, 335)
  for i in range(3) {
    indicator(P, u, xs.at(i), 197, 74, 50, ("X₁", "X₂", "X₃").at(i))
  }
  // 因子 → 指标箭头
  path(P, 191, 86, 47, 172)
  path(P, 191, 86, 191, 172)
  path(P, 191, 86, 335, 172)
  // 误差项与箭头
  for i in range(3) {
    err(P, u, xs.at(i), 266, 21, ("ε₁", "ε₂", "ε₃").at(i))
    path(P, xs.at(i), 244, xs.at(i), 222)
  }
})
