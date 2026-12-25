// ============================================================
// 图 40-4：正文残句（467×57 像素）
// "using expressions E_0 = ¬S_0, E_1 = S_0 ∧ S_1, and E_2 = S_0 ∧ S_2. Under mapping B_I functions V_0 and"
// ============================================================
#set page(width: 467pt, height: 57pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16.5pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(467, 57), fill: white, stroke: none)
  draw.content(P(2, 20), anchor: "west",
    [using expressions E = ¬S, E = S ∧ S, and E = S ∧ S. Under mapping B functions V and])
})
