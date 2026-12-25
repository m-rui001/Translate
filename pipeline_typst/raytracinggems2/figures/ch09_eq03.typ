// ============================================================
// 图 9-2 的英文图注残行（原图裁切所得）
// "x-axis shows the angle of incident light (θ_i, in degrees)..."
// ============================================================
#set page(width: 1368pt, height: 55pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1368, 55), fill: white, stroke: none)
  draw.content(P(10, 27), anchor: "west",
    text(font: "Arial", size: 25.5pt, style: "italic")[横轴为入射光角度（θ#sub[i]，单位：度），纵轴为 [0–1] 的部分])
})
