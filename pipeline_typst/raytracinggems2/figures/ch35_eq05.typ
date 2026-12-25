// ============================================================
// 图 35-5：正文残句（1382×58 像素）
// "set A, we will use a data set made by four blobbies, whose bounding spheres S_bound,i intersect in"
// ============================================================
#set page(width: 1382pt, height: 58pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1382, 58), fill: white, stroke: none)
  draw.content(P(2, 29), anchor: "west",
    [set A, we will use a data set made by four blobbies, whose bounding spheres S#sub[bound,i] intersect in])
})
