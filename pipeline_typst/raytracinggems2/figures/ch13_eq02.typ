// ============================================================
// 图 13-1 的英文图注残行（原图裁切所得）
// "wavelength λ = 580 nm (σ_t[λ] = 5.5). In (a) red light is..."
// ============================================================
#set page(width: 1384pt, height: 54pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1384, 54), fill: white, stroke: none)
  draw.content(P(8, 27), anchor: "west",
    text(font: "Arial", size: 24pt, style: "italic")[波长 λ = 580 nm（$σ_t [λ]$ = 5.5）。在 (a) 中红光被吸收得最少，产生颜色偏移。])
})
