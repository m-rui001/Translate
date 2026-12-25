// ============================================================
// 图 47-2：正文残句（219×70 像素）
// "random variable ξ₁."
// ============================================================
#set page(width: 219pt, height: 70pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(219, 70), fill: white, stroke: none)
  draw.content(P(8, 34), anchor: "west", [random variable ξ.])
})
