// 表 2.1 第 1 项 —— 菌落形态：圆形、隆起（球菌菌落示意）
// 原图：table-2.1-part-1.jpeg（74×73）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 74
#let H = 73
#let k = kit(W, H, wcm: 2.6)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 2.6cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  coccus(P, circle, 37, 37, 32)
})
