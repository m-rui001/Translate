// 表 2.2 第 2 项 —— 双球菌（成对排列）
// 原图：table-2.2-part-2.jpeg（94×58）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 94
#let H = 58
#let k = kit(W, H, wcm: 3.2)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 3.2cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  coccus(P, circle, 28, 29, 24)
  coccus(P, circle, 66, 29, 24)
})
