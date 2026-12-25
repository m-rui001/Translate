// ============================================================
// 图 33-6：正文残句（1298×57 像素）
// "deformations, where φ_C(Z) ≈ Z. The green square shows an area near the Julia set, where"
// ============================================================
#set page(width: 1298pt, height: 57pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1298, 57), fill: white, stroke: none)
  draw.content(P(4, 28), anchor: "west",
    [deformations, where φ(Z) ≈ Z. The green square shows an area near the Julia set, where])
})
