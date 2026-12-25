// ============================================================
// 图 40-5：正文残句（1378×58 像素）
// 说明用并/交/补表达可见性函数：V0=¬S0, V1=S0∧S1,
// V2=S0∧(S1∨S2), V3=¬S0∨S1∨S2；右为四个对象及其可见性可视化。
// ============================================================
#set page(width: 1378pt, height: 58pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1378, 58), fill: white, stroke: none)
  draw.content(P(2, 29), anchor: "west",
    [functions using conjunctions and negations of shapes: V = ¬S, V = S ∧ S, V = S ∧ (S ∨ S), and V = ¬S ∨ S ∨ S. Right: visualizations of the four objects and their visibility functions, with])
})
