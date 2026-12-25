// ============================================================
// 图 43-12：正文残句（1377×52 像素，含蓝色引用 43-1）
// ============================================================
#set page(width: 1377pt, height: 52pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(0, 0, 230)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1377, 52), fill: white, stroke: none)
  draw.content(P(2, 26), anchor: "west",
    [FLIP error map of the cloud in Figure #text(fill: blue)[43-1] scaled by 10×, because the error would otherwise be])
})
