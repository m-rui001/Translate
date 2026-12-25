// ============================================================
// 图 12-3 的英文图注残行（原图裁切所得）
// "and 12.6). Here, the horizontal axis represents time t ∈ [0, 1]..."
// ============================================================
#set page(width: 1388pt, height: 52pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1388, 52), fill: white, stroke: none)
  draw.content(P(10, 26), anchor: "west",
    text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", size: 23pt, style: "italic")[与式 12.6）。此处横轴表示时间 t ∈ [0, 1]，纵轴表示一个])
})
