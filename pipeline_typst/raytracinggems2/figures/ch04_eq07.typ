// ============================================================
// 图 4-6 的英文图注残行（原图裁切所得）
// "the barycentric version of de Casteljau’s algorithm. P′ is..."
// ============================================================
#set page(width: 1345pt, height: 57pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1345, 57), fill: white, stroke: none)
  draw.content(P(16, 28), anchor: "west", text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", size: 25pt, style: "italic")[de Casteljau 算法的重心版本。P′ 由二次……计算得到])
})
