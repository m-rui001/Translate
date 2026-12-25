// ============================================================
// 图 3-7 的英文图注残行（原图裁切所得）
// 内容："Bottom: full frame (180° diagonal)."
// ============================================================
#set page(width: 520pt, height: 57pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(520, 57), fill: white, stroke: none)
  draw.content(P(8, 28), anchor: "west", text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", size: 24pt, style: "italic")[下：全画幅（180° 对角线）。])
})
