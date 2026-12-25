// =====================================================================
// 图 4.16 —— 布尔公式 (x̄1 ∧ x2) ∧ (x̄2 ∨ x3) 的语法树
// 原图：figures/fig4.16.png（418×357）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 418
#let H = 357
#let k = kit(W, H, wcm: 8.0)
#let (P, circle, arr, txt) = (k.P, k.circle, k.arr, k.txt)

#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 17pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 1.1pt)
  let nodes = (
    (189, 45, 38, [∧]),
    (130, 157, 35, [∧]),
    (287, 157, 35, [∨]),
    (50, 300, 38, [$overline(x)_1$]),
    (162, 300, 38, [$x_2$]),
    (260, 300, 38, [$overline(x)_2$]),
    (365, 300, 38, [$x_3$]),
  )
  for (x, y, r, lab) in nodes {
    circle(x, y, r, stroke: lw)
    txt(x, y + (if r > 36 { 2 } else { 1 }), lab, size: if r > 36 { 18pt } else { 16pt })
  }
  // 子节点 → 父节点（粗箭头）
  arr((66, 270), (118, 186), t: 1.8pt, scale: 0.6)
  arr((160, 262), (140, 192), t: 1.8pt, scale: 0.6)
  arr((258, 264), (276, 190), t: 1.8pt, scale: 0.6)
  arr((350, 270), (300, 188), t: 1.8pt, scale: 0.6)
  arr((140, 128), (170, 78), t: 1.8pt, scale: 0.6)
  arr((277, 128), (208, 78), t: 1.8pt, scale: 0.6)
})
