// ============================================================
// 图 22-2：正文斜体残句（原图裁切 1291×52）：
// "sample with or without replacement (i.e., if we guarantee s = t),
//  can minimize the required"
// ============================================================
#set page(width: 1291pt, height: 52pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1291, 52), fill: white, stroke: none)
  draw.content(P(4, 26), anchor: "west",
    [sample with or without replacement (i.e., if we guarantee s = t), can minimize the required])
})
