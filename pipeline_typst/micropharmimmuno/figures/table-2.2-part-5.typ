// 表 2.2 第 5 项 —— 葡萄球菌（不规则葡萄串状堆积）
// 原图：table-2.2-part-5.jpeg（180×122）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 180
#let H = 122
#let k = kit(W, H, wcm: 5.8)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 5.8cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (x, y, r) in ((24, 78, 18), (46, 62, 18), (70, 46, 18), (94, 60, 18), (116, 40, 18),
                    (140, 52, 18), (158, 40, 16), (58, 88, 18), (82, 86, 18), (108, 82, 18),
                    (130, 74, 18), (150, 70, 16), (40, 98, 16), (68, 106, 16), (96, 104, 16)) {
    coccus(P, circle, x, y, r)
  }
})
