// ============================================================
// 图 10-10 的英文图注残行（原图裁切所得）
// "1920 × 1080. Our approach (bottom insets) provides smoother outputs..."
// ============================================================
#set page(width: 1316pt, height: 52pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1316, 52), fill: white, stroke: none)
  draw.content(P(10, 26), anchor: "west",
    text(font: "Arial", size: 24pt, style: "italic")[1920 × 1080。我们的方法（底部插图）在模糊区域提供更平滑的输出])
})
