// ============================================================
// 图 7-2 的英文图注残行（原图裁切所得）
// "2048 × 2048. Red is mip 2, cyan is mip 3, yellow is mip 4..."
// ============================================================
#set page(width: 1113pt, height: 52pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1113, 52), fill: white, stroke: none)
  draw.content(P(12, 26), anchor: "west", text(font: "Arial", size: 22pt)[2048 × 2048。红色为 mip 2，青色为 mip 3，黄色为 mip 4，紫色为 mip 5。])
})
