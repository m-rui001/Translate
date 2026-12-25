// 图 1.52 —— 测序成本表局部与 Yaniv Erlich (2015) 引文
// 原图 448×631（排印文字截图，重排为矢量文字）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 448
#let H = 631
#let wcm = 8.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 表头（左侧被裁切）
  txt(0, 26, "Rates", size: 7.7pt, anchor: "west")
  ln((56, 4), (56, 142), stroke: st(ink, 1.2pt))
  txt(66, 26, "Single molecule", size: 7.7pt, anchor: "west")
  ln((0, 44), (448, 44), stroke: st(ink, 1.2pt))
  ln((0, 96), (448, 96), stroke: st(ink, 0.6pt))
  txt(0, 70, "w", size: 6.6pt, anchor: "west")
  txt(186, 70, "no", size: 6.6pt, anchor: "west")
  txt(0, 122, "w", size: 6.6pt, anchor: "west")
  txt(186, 122, "no", size: 6.6pt, anchor: "west")
  txt(0, 168, "gh", size: 6.6pt, anchor: "west")
  txt(186, 168, "yes", size: 6.6pt, anchor: "west")
  // 引文 b
  txt(0, 320, "b", size: 6.6pt, anchor: "west")
  let quote = "“Back in 1990, sequencing 1 million\nnucleotides cost the equivalent of 15 tons of\ngold (adjusted to 1990 price). At that time,\nthis amount of material was equivalent to\nthe output of all United States gold mines\ncombined over two weeks. Fast-forwarding\nto the present, sequencing 1 million\nnucleotides is equivalent to the value of ~30\ng of aluminum. This is approximately the\namount of material needed to wrap five\nbreakfast sandwiches at a New York City\nfood cart.” –Yaniv Erlich (2015)."
  txt(50, 335, quote, size: 6.7pt, anchor: "north-west", style: "italic")
})
