// ============================================================
// 图 40-9：正文残句（1301×104 像素，两行）
// 相关对象可见性函数：V0=S0∨S1, V1=¬S0, V2=(¬S0∧S1)∨(S0∧¬S1), V3=¬S0∧S1。
// ============================================================
#set page(width: 1301pt, height: 104pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1301, 104), fill: white, stroke: none)
  draw.content(P(2, 30), anchor: "west",
    [shape S resolves to material M. The object visibility functions are V = S ∨ S, V = ¬S,])
  draw.content(P(2, 80), anchor: "west",
    [V = (¬S ∧ S) ∨ (S ∧ ¬S), and V = ¬S ∧ S.])
})
