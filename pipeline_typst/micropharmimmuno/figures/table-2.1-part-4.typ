// 表 2.1 第 4 项 —— 卵圆形 / 球杆菌形态
// 原图：table-2.1-part-4.jpeg（109×81）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 109
#let H = 81
#let k = kit(W, H, wcm: 3.8)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 3.8cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  oval(P, curve, 54, 40, 46, 32)
})
