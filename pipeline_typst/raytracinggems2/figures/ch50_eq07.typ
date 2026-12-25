// ============================================================
// 图 50-7：正文残片（216×52 像素）
// 仅含 "1920 × 1080" 文本。
// ============================================================
#set page(width: 216pt, height: 52pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(216, 52), fill: white, stroke: none)
  draw.content(P(4, 26), anchor: "west", [1920 × 1080])
})
