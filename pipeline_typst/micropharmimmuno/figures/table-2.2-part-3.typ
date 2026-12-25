// 表 2.2 第 3 项 —— 四联球菌（四个成方阵）
// 原图：table-2.2-part-3.jpeg（94×85）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 94
#let H = 85
#let k = kit(W, H, wcm: 3.2)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 3.2cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (x, y) in ((28, 24), (66, 24), (28, 61), (66, 61)) { coccus(P, circle, x, y, 21) }
})
