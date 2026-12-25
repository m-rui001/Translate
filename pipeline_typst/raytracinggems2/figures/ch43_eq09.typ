// ============================================================
// 图 43-9：正文残句（1399×100 像素，两行，含蓝色引用 [18]）
// ============================================================
#set page(width: 1399pt, height: 100pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(0, 0, 230)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1399, 100), fill: white, stroke: none)
  draw.content(P(2, 28), anchor: "west",
    [one sample per pixel at 1920 × 1080 resolution, with three bounces of multiple (isotropic)])
  draw.content(P(2, 76), anchor: "west",
    [scattering. We use the Moana cloud [#text(fill: blue)[18]] at 1000 × 680 × 1224 voxel resolution. As a baseline, we])
})
