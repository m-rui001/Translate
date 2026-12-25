// 表 2.2 第 7 项 —— 链杆菌（多个短杆首尾相连成链）
// 原图：table-2.2-part-7.jpeg（280×50）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 280
#let H = 50
#let k = kit(W, H, wcm: 8.0)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for i in range(6) {
    let x0 = 12 + i * 44
    let y = 24 + 2 * calc.sin(i * 1.3)
    ribbon(P, pl, ((x0, y), (x0 + 22, y - 1), (x0 + 42, y)), 9, k.u)
  }
})
