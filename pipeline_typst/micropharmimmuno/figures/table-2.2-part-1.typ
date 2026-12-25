// 表 2.2 第 1 项 —— 单球菌（单个球菌）
// 原图：table-2.2-part-1.jpeg（56×56）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 56
#let H = 56
#let k = kit(W, H, wcm: 2.0)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 2.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  coccus(P, circle, 28, 28, 22)
})
