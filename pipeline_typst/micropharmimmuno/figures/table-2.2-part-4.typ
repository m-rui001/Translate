// 表 2.2 第 4 项 —— 链球菌（不规则短链/葡萄串局部）
// 原图：table-2.2-part-4.jpeg（182×133）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 182
#let H = 133
#let k = kit(W, H, wcm: 6.0)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 6.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (x, y, r) in ((32, 100, 18), (44, 66, 18), (62, 34, 18), (90, 22, 18), (112, 40, 18), (132, 72, 18), (154, 62, 18), (138, 100, 16)) {
    coccus(P, circle, x, y, r)
  }
})
