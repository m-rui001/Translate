// 图 4.8 —— Graph 0 与 Graph 1 两种候选因果结构（原图 407×275）
#import "_kit.typ": *
#let W = 407
#let H = 275
#let K = kit(W, H, wcm: 10.0)
#let (txt, arr, circle) = (K.txt, K.arr, K.circle)
#set page(width: 10.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let node(x, y, s) = { circle(x, y, 27, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, s, size: 11pt) }
    txt(96, 58, [图 0], size: 11pt); txt(300, 58, [图 1], size: 11pt)
    node(45, 105, [B]); node(160, 105, [C]); node(100, 225, [E])
    arr((56, 129), (90, 198), col: ink, t: 1.0pt, scale: 0.45)
    node(252, 100, [B]); node(365, 100, [C]); node(312, 224, [E])
    arr((264, 124), (300, 198), col: ink, t: 1.0pt, scale: 0.45)
    arr((354, 124), (326, 198), col: ink, t: 1.0pt, scale: 0.45)
  })
}
