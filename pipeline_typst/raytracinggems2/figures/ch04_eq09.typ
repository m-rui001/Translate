// ============================================================
// 图 4-6 的英文图注残行（原图裁切所得）
// "results are then interpolated using v:u again to yield P′..."
// ============================================================
#set page(width: 1399pt, height: 57pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1399, 57), fill: white, stroke: none)
  draw.content(P(16, 28), anchor: "west", text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", size: 25pt, style: "italic")[再将结果用 v:u 插值即可得到 P′。右：我们的简单版本不需要])
})
