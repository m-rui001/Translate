// ============================================================
// 图 6-2 的英文图注残行（原图裁切所得）
// 含光线原点与方向的偏微分记号：(∂O/∂x, ∂O/∂y, ∂d/∂x, ∂d/∂y)。
// ============================================================
#set page(width: 1333pt, height: 70pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1333, 70), fill: white, stroke: none)
  draw.content(P(16, 34), anchor: "west", text(font: ("Times New Roman", "Noto Serif SC"), lang: "zh", size: 23pt, style: "italic")[光线起点与光线方向二者的微分，即 (∂O/∂x, ∂O/∂y, ∂d/∂x, ∂d/∂y)。这些量一起])
})
