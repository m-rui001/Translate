// 表 2.5 第 1 项 —— 链球菌（纵向排列的紫色球菌链）
// 原图：table-2.5-part-1.jpeg（64×167）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink
#import "_shapes.typ": gold, gold-d, gold-l, coccus, oval, ribbon

#let W = 64
#let H = 167
#let k = kit(W, H, wcm: 2.4)
#let (P, circle, pl, curve, rect) = (k.P, k.circle, k.pl, k.curve, k.rect)
#set page(width: 2.4cm, height: H * k.u * 1cm, margin: 0pt)
#let fill = rgb("#8a4fa8")
#let edge = rgb("#3c1e4e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for i in range(5) {
    let y = 22 + i * 31
    circle(32, y, 14, fill: fill, stroke: edge + 1.6pt)
    circle(27, y - 5, 5.5, fill: rgb("#c79bdd"), stroke: none)
  }
})
