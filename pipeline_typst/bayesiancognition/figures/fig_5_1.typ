// 图 5.1 —— 每个项目 i 的隐变量 z_i 与观测 x_i 的盘式记号（原图 121×235）
#import "_kit.typ": *
#let W = 121
#let H = 235
#let K = kit(W, H, wcm: 3.2)
#let (rect, txt, arr, circle) = (K.rect, K.txt, K.arr, K.circle)
#set page(width: 3.2cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    rect(20, 44, 100, 208, fill: white, stroke: st(ink, 1.1pt))
    circle(60, 78, 25, fill: white, stroke: st(ink, 1.1pt)); txt(60, 78, [$z_i$], size: 11pt)
    arr((60, 104), (60, 152), col: ink, t: 1.0pt, scale: 0.55)
    circle(60, 178, 25, fill: white, stroke: st(ink, 1.1pt)); txt(60, 178, [$x_i$], size: 11pt)
    txt(93, 196, [$n$], size: 11pt)
  })
}
