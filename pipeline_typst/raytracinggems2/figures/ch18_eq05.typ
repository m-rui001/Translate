// ============================================================
// 图 18-3 的英文图注残行（原图裁切所得）
// "post-processing. Scenes are rendered at a native 1024 × 768 resolution."
// ============================================================
#set page(width: 1049pt, height: 52pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1049, 52), fill: white, stroke: none)
  draw.content(P(10, 26), anchor: "west",
    text(font: "Arial", size: 22pt, style: "italic")[后处理。场景以原生 1024 × 768 分辨率渲染。])
})
