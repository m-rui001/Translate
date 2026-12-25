// 表 2.1 第 6 项 —— 螺旋菌（螺旋较紧密，斜向上升）
// 原图：table-2.1-part-6.jpeg（229×111）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 229
#let H = 111
#let k = kit(W, H, wcm: 7.4)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 7.4cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let pts = range(44).map(i => {
    let t = i / 43
    let x = 26 + t * 178
    let y = 86 - t * 52 + 16 * calc.sin(t * 4.5 * 2 * calc.pi)
    (x, y)
  })
  ribbon(P, pl, pts, 7.0, k.u)
})
