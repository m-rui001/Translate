// =====================================================================
// behaviorTree_highLevel —— 高层行为树：根 → 与三个顺序动作节点
// 原图：pipeline_typst/manipulation/figures/behaviorTree_highLevel.png（372×71 px）
// 根节点经三条箭头分别指向 Find Ball / Pick Ball / Place Ball。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 372
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 71 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let arrowhead(x, y, dx, dy) = {
  draw.line(P(x, y), P(x - dx, y - dy), stroke: 1pt)
  draw.line(P(x, y), P(x - dy, y + dx), stroke: 1pt)
}

#context canvas({
  draw.rect(P(0, 0), P(372, 71), fill: white, stroke: none)

  // 根节点：黑色方框内的 →
  draw.rect(P(175, 1), P(198, 30), stroke: 1.2pt)
  draw.content(P(186.5, 15.5), text(size: 11pt)[→], anchor: "center")

  // 三个动作节点（圆角矩形）
  draw.rect(P(1, 38), P(75, 70), radius: 6pt, stroke: 1.1pt)
  draw.content(P(41, 54), text(size: 10pt)[找球], anchor: "center")
  draw.rect(P(148, 38), P(224, 70), radius: 6pt, stroke: 1.1pt)
  draw.content(P(186, 54), text(size: 10pt)[取球], anchor: "center")
  draw.rect(P(298, 38), P(371, 70), radius: 6pt, stroke: 1.1pt)
  draw.content(P(334, 54), text(size: 10pt)[放球], anchor: "center")

  // 根底到三个子节点的箭头
  draw.line(P(186, 30), P(40, 38), stroke: 1pt)
  draw.line(P(186, 30), P(186, 38), stroke: 1pt)
  draw.line(P(187, 30), P(333, 38), stroke: 1pt)
})
