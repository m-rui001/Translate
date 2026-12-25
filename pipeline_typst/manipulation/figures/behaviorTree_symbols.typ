// =====================================================================
// behaviorTree_symbols —— 行为树四类节点符号图例
// 原图：pipeline_typst/manipulation/figures/behaviorTree_symbols.png（506×115 px）
// 依次为：→ Sequence、? Fallback、圆角框 Action、椭圆 Condition。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 506
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 115 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ellipse(cx, cy, rx, ry, stroke: 1pt) = {
  let pts = range(48).map(i => {
    let t = 2 * calc.pi * i / 48
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(506, 115), fill: white, stroke: none)

  // Sequence
  draw.rect(P(33, 21), P(58, 45), stroke: 1.3pt)
  draw.content(P(45.5, 33), text(size: 11pt)[→], anchor: "center")
  draw.content(P(46, 88), text(size: 11pt)[顺序], anchor: "center")

  // Fallback
  draw.rect(P(137, 17), P(162, 42), stroke: 1.3pt)
  draw.content(P(149.5, 29.5), text(size: 11pt)[?], anchor: "center")
  draw.content(P(150, 88), text(size: 11pt)[回退], anchor: "center")

  // Action
  draw.rect(P(242, 12), P(322, 48), radius: 6pt, stroke: 1.2pt)
  draw.content(P(282, 30), text(size: 11pt)[取球], anchor: "center")
  draw.content(P(282, 88), text(size: 11pt)[动作], anchor: "center")

  // Condition
  ellipse(438, 31, 53, 19, stroke: 1.2pt)
  draw.content(P(438, 31), text(size: 11pt)[手空], anchor: "center")
  draw.content(P(438, 88), text(size: 11pt)[条件], anchor: "center")
})
