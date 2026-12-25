// ============================================================
// 图 10-4 的英文图注残行（原图裁切所得）
// "angle α. The spread of the normal n is modeled by the angle β..."
// ============================================================
#set page(width: 1399pt, height: 52pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1399, 52), fill: white, stroke: none)
  draw.content(P(10, 26), anchor: "west",
    text(font: "Arial", size: 25pt, style: "italic")[角 α。法线 n 的散布由角 β 建模。右：我们创建折射光线])
})
