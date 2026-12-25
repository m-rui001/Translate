// 表 1.7 第 4 部分 —— 嗜碱性粒细胞（basophil）：粗大深紫嗜碱颗粒覆盖胞体
// 原图：table-1.7-part-4.png（93×87）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 93
#let H = 87
#let k = kit(W, H, wcm: 3.0)
#let (P, circle, curve) = (k.P, k.circle, k.curve)
#set page(width: 3.0cm, height: H * k.u * 1cm, margin: 0pt)

#let blob(cx, cy, rx, ry, fill: black, stroke: none, sw: 1pt) = {
  let pts = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.08 * calc.sin(2 * t + 0.5) + 0.04 * calc.cos(3 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: if stroke == none { none } else { st(stroke, sw) }, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 胞体：淡蓝紫底、蓝灰边缘
  blob(46, 44, 44, 40, fill: rgb("#d9dcee"), stroke: rgb("#6d84b4"), sw: 1.6pt)
  // 胞质内密布的紫红颗粒
  let pts = ((14, 30), (22, 18), (34, 12), (48, 10), (62, 14), (74, 20), (82, 32), (84, 46),
             (80, 60), (72, 70), (60, 78), (46, 80), (32, 76), (22, 68), (14, 56), (10, 44),
             (30, 30), (40, 42), (58, 34), (66, 50), (50, 58), (36, 64), (26, 50), (74, 40))
  for (i, pt) in pts.enumerate() {
    let (x, y) = pt
    circle(x, y, 2.0, fill: rgb("#a85a9e"), stroke: none)
  }
  // 中央不规则大核（深紫，被颗粒部分遮盖）
  blob(46, 48, 24, 20, fill: rgb("#4a2a6a"), stroke: rgb("#33204a"), sw: 1pt)
  // 核内深色颗粒
  for (x, y) in ((34, 40), (42, 36), (52, 40), (58, 48), (50, 54), (40, 56), (30, 50), (58, 58), (46, 46)) {
    circle(x, y, 1.8, fill: rgb("#2e1a42"), stroke: none)
  }
})
