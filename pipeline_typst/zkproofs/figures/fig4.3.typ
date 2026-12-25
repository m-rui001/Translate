// =====================================================================
// 图 4.3 —— 布尔公式 (x̄1 ∧ x2) ∧ (x3 ∨ x4) 的语法树
// 原图：figures/fig4.3.png（639×566）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 639
#let H = 566
#let k = kit(W, H, wcm: 9.5)
#let (P, circle, arr, txt) = (k.P, k.circle, k.arr, k.txt)

#set page(width: 9.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 20pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 1.1pt)
  let nodes = (
    (318, 101, 45, [∧]),
    (218, 241, 45, [∧]),
    (405, 241, 45, [∨]),
    (137, 417, 48, [$overline(x)_1$]),
    (247, 417, 48, [$x_2$]),
    (354, 417, 48, [$x_3$]),
    (470, 417, 48, [$x_4$]),
  )
  for (x, y, r, lab) in nodes {
    circle(x, y, r, stroke: lw)
    txt(x, y + (if r > 46 { 3 } else { 1 }), lab, size: if r > 46 { 21pt } else { 20pt })
  }
  // 叶子 → 与/或节点
  arr((160, 374), (198, 285), t: 2pt, scale: 0.65)
  arr((245, 369), (222, 289), t: 2pt, scale: 0.65)
  arr((365, 374), (382, 286), t: 2pt, scale: 0.65)
  arr((448, 374), (430, 289), t: 2pt, scale: 0.65)
  // 第二层 → 根
  arr((245, 198), (290, 143), t: 2pt, scale: 0.65)
  arr((382, 198), (345, 143), t: 2pt, scale: 0.65)
})
