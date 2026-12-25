// 前馈激活 (a) 与误差反向传播 (b) 的 Δ 计算示意
#set page(width: 14cm, height: 5.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let W = 713
#let H = 294
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, arr, circle, ln) = (K.P, K.txt, K.arr, K.circle, K.ln)
// 网络层：每层 6 个神经元（y 或 x 输入层底部的 3 个）
#let net(ox, oy, top_label, col_top, col_mid, col_bot) = {
  txt(ox + 30, oy + 12, top_label, size: 8pt)
  // 输出层 3 个节点
  for i in range(3) { circle(ox + 100 + i * 28, oy + 110, 11, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  // 隐藏层 3 个节点
  for i in range(3) { circle(ox + 100 + i * 28, oy + 170, 11, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  // 输入层 4 个节点
  for i in range(4) { circle(ox + 86 + i * 28, oy + 230, 11, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // ---- a) Feedforward Activation ----
  txt(20, 40, [目标], size: 9pt)
  txt(20, 68, [输出 z], size: 9pt)
  txt(20, 118, [隐藏层 y], size: 9pt)
  txt(20, 170, [输入 x], size: 9pt)
  txt(110, 32, [t], size: 8pt)
  arr((110, 42), (110, 58), scale: 0.35)
  // 输出层 k 标记
  circle(140, 66, 11, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt))
  txt(140, 66, [k], size: 8pt)
  circle(180, 66, 12, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt))
  // 隐藏层与输入层
  for i in range(4) { circle(138 + i * 30, 130, 10, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  txt(183, 130, [j], size: 8pt)
  for i in range(4) { circle(138 + i * 30, 182, 10, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  // 连接线
  for i in range(4) { ln((138 + i * 30, 172), (140, 76), stroke: st(lgray, 0.4pt)) }
  for i in range(4) { ln((138 + i * 30, 172), (180, 78), stroke: st(lgray, 0.4pt)) }
  for i in range(4) { ln((138 + i * 30, 120), (140, 76), stroke: st(lgray, 0.4pt)) }
  for i in range(4) { ln((138 + i * 30, 120), (180, 78), stroke: st(lgray, 0.4pt)) }
  txt(280, 66, [z = f(Σ], size: 8pt)
  txt(318, 62, [i], size: 5pt)
  txt(325, 66, [y w], size: 8pt)
  txt(350, 62, [i], size: 5pt)
  txt(357, 66, [)], size: 8pt)
  txt(280, 122, [y = f(Σ x], size: 8pt)
  txt(330, 118, [i], size: 5pt)
  txt(338, 122, [w], size: 8pt)
  txt(355, 118, [ij], size: 5pt)
  txt(368, 122, [)], size: 8pt)
  txt(160, 240, [a) 前馈激活], size: 10pt)
  // ---- b) Error Backpropagation ----
  txt(420, 40, [t], size: 8pt)
  arr((420, 44), (420, 58), scale: 0.35)
  txt(410, 68, [t - z], size: 9pt)
  txt(430, 86, [δ = t - z], size: 8pt, anchor: "start")
  // 网络
  for i in range(3) { circle(505 + i * 24, 110, 10, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  for i in range(3) { circle(505 + i * 24, 168, 10, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  for i in range(4) { circle(495 + i * 24, 228, 10, fill: rgb("#f5c6c0"), stroke: st(rgb("#9e3b30"), 0.7pt)) }
  for i in range(4) { ln((495 + i * 24, 218), (505, 120), stroke: st(lgray, 0.4pt)) }
  for i in range(4) { ln((495 + i * 24, 218), (529, 120), stroke: st(lgray, 0.4pt)) }
  for i in range(4) { ln((495 + i * 24, 218), (553, 120), stroke: st(lgray, 0.4pt)) }
  // 误差向下传播的红色箭头
  arr((529, 122), (529, 158), col: rgb("#c62828"), t: 0.9pt, scale: 0.4)
  arr((529, 180), (529, 216), col: rgb("#c62828"), t: 0.9pt, scale: 0.4)
  txt(600, 108, [δ = t - z], size: 8pt, anchor: "start")
  txt(600, 128, [Δw = yδ = y(t - z)], size: 8pt, anchor: "start")
  txt(600, 166, [δ = (Σ t], size: 8pt, anchor: "start")
  txt(650, 162, [k], size: 5pt)
  txt(660, 166, [w], size: 8pt)
  txt(676, 162, [jk], size: 5pt)
  txt(695, 166, [- Σ z w) y'], size: 6pt)
  txt(600, 194, [Δw = xδ], size: 8pt, anchor: "start")
  txt(500, 248, [b) 误差反向传播], size: 10pt)
})
