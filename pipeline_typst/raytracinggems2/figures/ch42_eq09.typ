// ============================================================
// 图 42-9：正文残句（1392×52 像素）
// "composed of only metallic materials (i.e., conductors). All rendered images (512 × 512 pixels) are"
// ============================================================
#set page(width: 1392pt, height: 52pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1392, 52), fill: white, stroke: none)
  draw.content(P(2, 26), anchor: "west",
    [composed of only metallic materials (i.e., conductors). All rendered images (512 × 512 pixels) are])
})
