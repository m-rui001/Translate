// 表 1.7 第 6 部分 —— 单核细胞（monocyte）：肾脏形/马蹄形大核，胞质较多
// 原图：table-1.7-part-6.png（127×129）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 127
#let H = 129
#let k = kit(W, H, wcm: 4.0)
#let (P, circle, curve) = (k.P, k.circle, k.curve)
#set page(width: 4.0cm, height: H * k.u * 1cm, margin: 0pt)

#let blob(cx, cy, rx, ry, fill: black, stroke: none, sw: 1pt) = {
  let pts = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + 0.08 * calc.sin(2 * t + 0.9) + 0.04 * calc.cos(3 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: if stroke == none { none } else { st(stroke, sw) }, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 胞体：淡紫、不规则圆润
  blob(63, 66, 60, 58, fill: rgb("#d9cfe9"), stroke: rgb("#a58fc6"), sw: 1.6pt)
  // 上方高光区（更浅）
  blob(62, 34, 30, 18, fill: rgb("#ece6f5"), stroke: none)
  // 马蹄形/肾形核：两个圆弧叶在下方相连
  blob(43, 62, 17, 22, fill: rgb("#8b63ad"), stroke: rgb("#6d4a90"), sw: 1.2pt)
  blob(86, 62, 17, 22, fill: rgb("#8b63ad"), stroke: rgb("#6d4a90"), sw: 1.2pt)
  blob(64, 86, 36, 16, fill: rgb("#8b63ad"), stroke: rgb("#6d4a90"), sw: 1.2pt)
  // 核凹陷处（浅色胞质）
  blob(64, 64, 13, 15, fill: rgb("#cbb8e3"), stroke: none)
})
