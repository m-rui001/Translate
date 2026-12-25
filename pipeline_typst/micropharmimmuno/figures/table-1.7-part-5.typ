// 表 1.7 第 5 部分 —— 淋巴细胞（lymphocyte）：大核、薄层胞质
// 原图：table-1.7-part-5.png（93×193，上下两个细胞示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 93
#let H = 193
#let k = kit(W, H, wcm: 3.0)
#let (P, circle, curve) = (k.P, k.circle, k.curve)
#set page(width: 3.0cm, height: H * k.u * 1cm, margin: 0pt)

#let blob(cx, cy, rx, ry, fill: black, stroke: none, sw: 1pt) = {
  let pts = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.07 * calc.sin(2 * t + 0.5) + 0.03 * calc.cos(3 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: if stroke == none { none } else { st(stroke, sw) }, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 上方较大淋巴细胞 ----
  blob(46, 46, 42, 42, fill: rgb("#c9b3dd"), stroke: rgb("#9b83bd"), sw: 1.6pt)
  // 胞质内少量紫色颗粒
  for (x, y) in ((18, 20), (26, 14), (14, 34), (20, 42), (26, 56), (16, 58), (22, 70), (34, 76), (46, 80), (58, 76), (68, 66), (72, 52), (74, 38), (66, 22), (54, 12), (38, 10)) {
    circle(x, y, 1.7, fill: rgb("#8f6db5"), stroke: none)
  }
  // 大而圆的深紫细胞核
  blob(48, 48, 27, 25, fill: rgb("#7d4fa8"), stroke: rgb("#5e3a84"), sw: 1.2pt)
  circle(48, 48, 18, fill: rgb("#8f63b8"), stroke: none)

  // ---- 下方较小淋巴细胞 ----
  blob(46, 150, 29, 28, fill: rgb("#c9b3dd"), stroke: rgb("#9b83bd"), sw: 1.4pt)
  // 核呈不规则块状（偏左侧）
  blob(42, 152, 17, 16, fill: rgb("#7d4fa8"), stroke: rgb("#5e3a84"), sw: 1pt)
  // 核内染色质纹理（浅色小曲）
  draw.line(P(34, 146), P(42, 150), P(38, 158), P(48, 160), stroke: st(rgb("#b18fd3"), 1.1pt))
  draw.line(P(40, 143), P(48, 146), P(50, 155), stroke: st(rgb("#b18fd3"), 1.1pt))
})
