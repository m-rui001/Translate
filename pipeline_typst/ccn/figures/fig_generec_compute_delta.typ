// 泛化误差反向传播：a) Expectation/Minus 与 b) Outcome/Plus 两网络及 Δ 计算
#set page(width: 15cm, height: 5.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let W = 860
#let H = 294
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, arr, circle, ln) = (K.P, K.txt, K.arr, K.circle, K.ln)
#let col = rgb("#c0392b")
#let node(cx, cy, r: 8) = circle(cx, cy, r, fill: rgb("#f5c6c0"), stroke: st(col, 0.7pt))
#let network(ox, oy) = {
  for i in range(3) { node(ox + 60 + i * 22, oy + 26) }
  for i in range(3) { node(ox + 60 + i * 22, oy + 76) }
  for i in range(4) { node(ox + 52 + i * 22, oy + 126) }
  for i in range(4) { ln((ox + 52 + i * 22, oy + 118), (ox + 60, oy + 34), stroke: st(lgray, 0.35pt)) }
  for i in range(4) { ln((ox + 52 + i * 22, oy + 118), (ox + 82, oy + 34), stroke: st(lgray, 0.35pt)) }
  for i in range(4) { ln((ox + 52 + i * 22, oy + 118), (ox + 104, oy + 34), stroke: st(lgray, 0.35pt)) }
  for i in range(3) { ln((ox + 60 + i * 22, oy + 68), (ox + 60, oy + 34), stroke: st(lgray, 0.35pt)) }
  for i in range(3) { ln((ox + 60 + i * 22, oy + 68), (ox + 82, oy + 34), stroke: st(lgray, 0.35pt)) }
  for i in range(3) { ln((ox + 60 + i * 22, oy + 68), (ox + 104, oy + 34), stroke: st(lgray, 0.35pt)) }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // ---- a) Expectation / Minus ----
  txt(16, 46, [输出 z], size: 8pt)
  txt(16, 96, [隐藏层 y], size: 8pt)
  txt(16, 146, [输入 x], size: 8pt)
  network(96, 16)
  txt(260, 34, [z = f(Σ y], size: 7pt)
  txt(312, 30, [j], size: 5pt)
  txt(320, 34, [w], size: 7pt)
  txt(336, 30, [ij], size: 5pt)
  txt(348, 34, [)], size: 7pt)
  txt(260, 84, [y = f(Σ], size: 7pt)
  txt(300, 80, [i], size: 5pt)
  txt(306, 84, [x w], size: 7pt)
  txt(330, 80, [i], size: 5pt)
  txt(335, 90, [+ Σ z w], size: 7pt)
  txt(392, 96, [, y'], size: 7pt)
  txt(100, 176, [a) 期望 / 减], size: 10pt)
  // ---- b) Outcome / Plus ----
  txt(450, 46, [输出 z'], size: 8pt)
  txt(450, 96, [隐藏层 y'], size: 8pt)
  txt(450, 146, [输入 x'], size: 8pt)
  network(530, 16)
  // 顶部 t 箭头
  txt(614, 8, [t], size: 8pt)
  arr((614, 12), (614, 20), scale: 0.3)
  txt(695, 30, [δ = t - z = z' - z], size: 7pt)
  txt(695, 60, [Δw = yδ = y(z' - z)], size: 7pt)
  txt(695, 90, [δ = (Σ t], size: 7pt)
  txt(754, 86, [k], size: 5pt)
  txt(762, 90, [w], size: 7pt)
  txt(778, 86, [jk], size: 5pt)
  txt(798, 90, [- Σ z w) y' = y' - y], size: 6.5pt)
  txt(480, 176, [b) 结果 / 加], size: 10pt)
})
