// ============================================================
// 图 30-12：光线微分协方差矩阵公式 (30.9) 与 (30.10)（1457×200 像素）
// C_p、C_d 为两个外积矩阵；粗体 p'、p、q 为向量微分。
// ============================================================
#set page(width: 1457pt, height: 200pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en", size: 26pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1457, 200), fill: white, stroke: none)
  draw.content(P(220, 50), anchor: "west", text(size: 27pt)[$
    bold(C)_p = ( (∂bold(p)'/∂u, ∂bold(p)'/∂v) ) ( (∂bold(p)'/∂u, ∂bold(p)'/∂v) )^T,
  $])
  draw.content(P(220, 140), anchor: "west", text(size: 27pt)[$
    bold(C)_d = ( (∂bold(p)'/∂p, ∂bold(p)'/∂q) ) ( (∂bold(p)'/∂p, ∂bold(p)'/∂q) )^T.
  $])
  draw.content(P(1430, 50), anchor: "east", text(size: 24pt)[(30.9)])
  draw.content(P(1430, 140), anchor: "east", text(size: 24pt)[(30.10)])
})
