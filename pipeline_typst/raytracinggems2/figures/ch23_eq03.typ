// ============================================================
// 图 23-3：正文斜体残句（1326×54）：
// "observed from direction ω_o, and averaging them. A basic
//  implementation might select a light"
// ============================================================
#set page(width: 1326pt, height: 54pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1326, 54), fill: white, stroke: none)
  draw.content(P(4, 27), anchor: "west",
    [observed from direction ω#sub[o], and averaging them. A basic implementation might select a light])
})
