// 表 2.1 第 5 项 —— 波状菌（螺旋体，波浪较平缓）
// 原图：table-2.1-part-5.jpeg（222×50）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 222
#let H = 50
#let k = kit(W, H, wcm: 7.2)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 7.2cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let pts = range(48).map(i => {
    let x = 12 + i / 47 * 198
    let y = 25 + 8.5 * calc.sin((x - 12) / 198 * 3.5 * 2 * calc.pi)
    (x, y)
  })
  ribbon(P, pl, pts, 5.2, k.u)
})
