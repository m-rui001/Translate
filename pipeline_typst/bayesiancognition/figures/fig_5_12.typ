// 图 5.12 —— 隐状态 z_1…z_4 的马尔可夫链与观测 x_1…x_4（原图 358×201）
#import "_kit.typ": *
#let W = 358
#let H = 201
#let K = kit(W, H, wcm: 8.0)
#let (txt, arr, circle) = (K.txt, K.arr, K.circle)
#set page(width: 8.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let n(x, y, s) = { circle(x, y, 24, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, s, size: 11pt) }
    n(40, 52, $z_1$); n(132, 52, $z_2$); n(226, 52, $z_3$); n(318, 52, $z_4$)
    arr((64, 52), (108, 52), col: ink, t: 1.0pt, scale: 0.45)
    arr((156, 52), (202, 52), col: ink, t: 1.0pt, scale: 0.45)
    arr((250, 52), (294, 52), col: ink, t: 1.0pt, scale: 0.45)
    n(40, 152, $x_1$); n(132, 152, $x_2$); n(226, 152, $x_3$); n(318, 152, $x_4$)
    for x in (40, 132, 226, 318) { arr((x, 76), (x, 128), col: ink, t: 1.0pt, scale: 0.45) }
  })
}
