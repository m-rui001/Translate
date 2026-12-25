// 表 2.1 第 2 项 —— 杆菌形态：直杆状（棒状）
// 原图：table-2.1-part-2.jpeg（121×54）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 121
#let H = 54
#let k = kit(W, H, wcm: 4.2)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 4.2cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ribbon(P, pl, ((16,27), (60,27), (105,27)), 19, k.u)
})
