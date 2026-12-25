// ============================================================
// 图 42-11：正文残句（1344×56 像素）
// "random offset ξ allows jittering the wavelength in the interval [λ⁻, λ⁺]. Each tabulated asset is"
// ============================================================
#set page(width: 1344pt, height: 56pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1344, 56), fill: white, stroke: none)
  draw.content(P(2, 28), anchor: "west",
    [random offset ξ allows jittering the wavelength in the interval [λ, λ]. Each tabulated asset is])
})
