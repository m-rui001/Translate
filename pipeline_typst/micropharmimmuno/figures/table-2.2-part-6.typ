// 表 2.2 第 6 项 —— 球杆菌（短粗杆状，两端圆钝）
// 原图：table-2.2-part-6.jpeg（88×42）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 88
#let H = 42
#let k = kit(W, H, wcm: 3.0)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 3.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ribbon(P, pl, ((16,21), (44,21), (71,21)), 15, k.u)
})
