// ============================================================
// 图 33-10：正文残句（1457×110 像素，第二行被下边缘裁切）
// 第一行：calculus, we have ∂/∂v_i f(P) = v_i · ∇f(P), therefore m ≈ Σ_i v_i h v_i · ∇f(P). We look at
// ============================================================
#set page(width: 1457pt, height: 110pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1457, 110), fill: white, stroke: none)
  draw.content(P(4, 30), anchor: "west",
    [calculus, we have ∂/∂v f(P) = v · ∇f(P), therefore m ≈ Σ v h v · ∇f(P). We look at])
  // 第二行仅露出字顶（被下边缘截断）
  draw.content(P(4, 104), anchor: "west",
    text(size: 24pt, style: "italic")[the local behavior of the integral of the function along the direction v.])
})
