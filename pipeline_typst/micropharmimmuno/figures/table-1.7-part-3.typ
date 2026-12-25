// 表 1.7 第 3 部分 —— 嗜酸性粒细胞（eosinophil）：双叶核 + 粉红色嗜酸颗粒
// 原图：table-1.7-part-3.png（112×96）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 112
#let H = 96
#let k = kit(W, H, wcm: 3.4)
#let (P, circle, curve) = (k.P, k.circle, k.curve)
#set page(width: 3.4cm, height: H * k.u * 1cm, margin: 0pt)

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
  // 胞体：粉红、带橙红边缘
  blob(56, 48, 47, 37, fill: rgb("#f2a3ae"), stroke: rgb("#e0737f"), sw: 1.4pt)
  // 胞质内细小嗜酸颗粒
  let seeds = ((22, 30), (30, 46), (38, 24), (48, 18), (59, 22), (72, 26), (80, 36), (86, 48),
               (82, 62), (74, 70), (60, 78), (46, 76), (34, 70), (24, 62), (18, 46), (40, 58),
               (52, 68), (66, 56), (56, 40), (70, 42), (44, 34), (30, 54), (76, 54), (62, 64))
  for (i, pt) in seeds.enumerate() {
    let (x, y) = pt
    if calc.sin(i * 3.1) > -0.3 {
      circle(x, y, 1.4, fill: rgb("#e06a52"), stroke: none)
    }
  }
  // 双叶核（深紫、两个相连椭圆）
  blob(45, 34, 18, 13, fill: rgb("#5b2d6e"), stroke: rgb("#42204f"), sw: 1pt)
  blob(48, 58, 15, 13, fill: rgb("#5b2d6e"), stroke: rgb("#42204f"), sw: 1pt)
  draw.line(P(52, 44), P(50, 50), stroke: st(rgb("#5b2d6e"), 4pt))
})
