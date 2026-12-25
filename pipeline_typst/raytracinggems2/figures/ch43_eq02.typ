// ============================================================
// 图 43-2：正文残句（1330×100 像素，两行）
// 说明在 1920×1080、RTX 3090 上的性能与优化。
// ============================================================
#set page(width: 1330pt, height: 100pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1330, 100), fill: white, stroke: none)
  draw.content(P(2, 28), anchor: "west",
    [using our approach at 1920 × 1080 resolution on an NVIDIA RTX 3090. Our optimizations and])
  draw.content(P(2, 76), anchor: "west",
    [reductions in memory traffic deliver around 13–14 ms per frame for this scene.])
})
