// ============================================================
// 图 48-5：正文残句（1322×52 像素）
// "surfaces with roughness > 0.75, 2.09 ms. Timings given for NVIDIA RTX 3090 at 1920 × 1080"
// ============================================================
#set page(width: 1322pt, height: 52pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1322, 52), fill: white, stroke: none)
  draw.content(P(2, 26), anchor: "west",
    [surfaces with roughness > 0.75, 2.09 ms. Timings given for NVIDIA RTX 3090 at 1920 × 1080])
})
