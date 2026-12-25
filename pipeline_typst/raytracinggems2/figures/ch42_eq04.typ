// ============================================================
// 图 42-4：三刺激线性色彩公式的变量说明（1458×274 像素）
// N_m 为照度归一化因子，r(λ) 光谱反射率，L_e(λ) 光源 SPD 等。
// ============================================================
#set page(width: 1458pt, height: 274pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1458, 274), fill: white, stroke: none)
  draw.content(P(2, 28), anchor: "west",
    [where N = ∫ L(λ) ȳ(λ) thin thin "d"λ is the illuminance normalization factor, r(λ) is the spectral reflectance])
  draw.content(P(2, 82), anchor: "west",
    [value, L(λ) is the spectral power distribution (SPD) of the rendering illuminant, L(λ) is the SPD of the])
  draw.content(P(2, 136), anchor: "west",
    [illuminant used for measuring reflectance, and c̄(λ) is one of the color matching functions (x̄(λ), ȳ(λ), z̄(λ)).])
})
