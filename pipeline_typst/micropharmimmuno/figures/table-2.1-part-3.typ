// 表 2.1 第 3 项 —— 弯曲杆菌：弧形（逗点状）
// 原图：table-2.1-part-3.jpeg（146×87）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 146
#let H = 87
#let k = kit(W, H, wcm: 5.0)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 5.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ribbon(P, pl, ((22,22), (50,26), (76,38), (98,54), (118,66)), 17, k.u)
})
