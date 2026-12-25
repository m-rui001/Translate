// ============================================================
// 图 40-7：正文残句（1398×105 像素，两行）
// 说明 S0 解析为材质 M2，给出对象可见性函数 V0..V3。
// ============================================================
#set page(width: 1398pt, height: 105pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1398, 105), fill: white, stroke: none)
  draw.content(P(2, 29), anchor: "west",
    [shape S resolves to material M. The object visibility functions are V = S ∨ S, V = ¬S,])
  draw.content(P(2, 81), anchor: "west",
    [V = (¬S ∧ S) ∨ (S ∧ ¬S), and V = ¬S ∧ S.])
})
