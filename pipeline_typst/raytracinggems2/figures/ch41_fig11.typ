// ============================================================
// 图 41-11（截图片段）：仅含底部绿色分隔线（849×31 像素）
// ============================================================
#set page(width: 849pt, height: 31pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 31), fill: white, stroke: none)
  draw.line(P(16, 15), P(832, 15), stroke: 4pt + rgb(0, 71, 49))
})
