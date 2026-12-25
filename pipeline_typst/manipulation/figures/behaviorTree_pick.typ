// =====================================================================
// behaviorTree_pick —— Pick Ball 子树展开图
// 原图：pipeline_typst/manipulation/figures/behaviorTree_pick.png（372×202 px）
// 根 → 分左右 Find Ball / Place Ball，中间竖线下接 Pick Ball 复合节点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 372
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 202 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let ellipse(cx, cy, rx, ry, stroke: 1pt) = {
  let pts = range(48).map(i => {
    let t = 2 * calc.pi * i / 48
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: stroke)
}
#let head(x, y, dx, dy) = {
  draw.line(P(x, y), P(x - dx - dy, y - dy + dx), stroke: 1pt)
  draw.line(P(x, y), P(x - dx + dy, y - dy - dx), stroke: 1pt)
}

#context canvas({
  draw.rect(P(0, 0), P(372, 202), fill: white, stroke: none)

  // 根节点 →
  draw.rect(P(174, 1), P(204, 30), stroke: 1.3pt)
  draw.content(P(189, 15), text(size: 14pt)[→], anchor: "center")

  // 顶层两个动作节点
  draw.rect(P(1, 40), P(78, 72), radius: 6pt, stroke: 1.1pt)
  draw.content(P(39, 56), text(size: 9pt)[找球], anchor: "center")
  draw.rect(P(298, 40), P(371, 72), radius: 6pt, stroke: 1.1pt)
  draw.content(P(334, 56), text(size: 9pt)[放球], anchor: "center")

  // 根 → 左右节点（斜箭头）
  draw.line(P(186, 30), P(72, 40), stroke: 1pt)
  head(73, 40, 6, 1)
  draw.line(P(192, 30), P(306, 40), stroke: 1pt)
  head(305, 40, -6, 1)
  // 根 → 中间竖线 → Pick Ball 外框
  draw.line(P(189, 30), P(189, 88), stroke: 1pt)
  head(189, 88, 0, 6)

  // Pick Ball 复合节点外框
  draw.rect(P(14, 78), P(364, 201), stroke: 1pt)
  draw.content(P(189, 146), text(size: 9pt)[取球], anchor: "center")

  // 内部根 →
  draw.rect(P(172, 88), P(202, 116), stroke: 1.2pt)
  draw.content(P(187, 102), text(size: 14pt)[→], anchor: "center")

  // 两个 Fallback ? 节点
  draw.rect(P(88, 128), P(114, 154), stroke: 1.1pt)
  draw.content(P(101, 141), text(size: 12pt)[?], anchor: "center")
  draw.rect(P(265, 128), P(291, 154), stroke: 1.1pt)
  draw.content(P(278, 141), text(size: 12pt)[?], anchor: "center")

  // → 到两个 ? 节点（斜线）
  draw.line(P(185, 116), P(104, 128), stroke: 1pt)
  head(104, 128, 3, 4)
  draw.line(P(190, 116), P(275, 128), stroke: 1pt)
  head(275, 128, -3, 4)

  // 左 ? 的两个叶子：椭圆 Ball Close、圆角框 Approach Ball
  ellipse(54, 181, 34, 18, stroke: 1pt)
  draw.content(P(54, 181), text(size: 8pt)[球靠近], anchor: "center")
  draw.rect(P(104, 163), P(179, 198), radius: 5pt, stroke: 1pt)
  draw.content(P(141.5, 180.5), text(size: 8pt)[接近球], anchor: "center")
  // 右 ? 的两个叶子：椭圆 Ball Grasped、圆角框 Grasp Ball
  ellipse(231, 181, 39, 18, stroke: 1pt)
  draw.content(P(231, 181), text(size: 8pt)[球已抓取], anchor: "center")
  draw.rect(P(282, 163), P(357, 198), radius: 5pt, stroke: 1pt)
  draw.content(P(319.5, 180.5), text(size: 8pt)[抓球], anchor: "center")

  // ? 底部到四个叶子的连接
  draw.line(P(100, 154), P(58, 163), stroke: 1pt)
  head(58, 164, 2, 6)
  draw.line(P(102, 154), P(135, 163), stroke: 1pt)
  head(135, 163, -2, 6)
  draw.line(P(277, 154), P(235, 163), stroke: 1pt)
  head(235, 164, 2, 6)
  draw.line(P(279, 154), P(315, 163), stroke: 1pt)
  head(315, 163, -2, 6)
})
