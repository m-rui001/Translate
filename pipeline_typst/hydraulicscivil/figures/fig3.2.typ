// =====================================================================
// 图 3.2 —— 阶跃应力 σ(t) 与蠕变应变 ε(t)
// 原图：figures/fig3.2.png（869×311）
// 左：σ 阶跃矩形；右：ε 由实线（带线性上升段）与虚线（更陡、更高）两条响应组成。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 869
#let H = 311
#let k = kit(W, H, wcm: 13.5)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let dotline = (2.2pt, 2.8pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图：σ(t) ----------
  arr((59, 256), (59, 44), t: 1.8pt, scale: 1.05)
  arr((59, 256), (303, 256), t: 1.8pt, scale: 1.05)
  txt(28, 48, [σ], size: 18pt)
  txt(318, 255, [t], size: 17pt)
  draw.line(P(119, 256), P(119, 191), P(160, 191), P(160, 256), stroke: st(ink, 1.6pt))
  draw.line(P(119, 256), P(119, 88), P(160, 88), P(160, 256),
    stroke: st(ink, 1.8pt, dash: dotline))

  // ---------- 右图：ε(t) ----------
  arr((697, 256), (697, 44), t: 1.8pt, scale: 1.05)
  arr((697, 256), (962, 256), t: 1.8pt, scale: 1.05)
  txt(662, 48, [ε], size: 18pt)
  txt(976, 255, [t], size: 17pt)

  // 实线响应：t=755 起线性上升至 (798,197)，随后保持水平
  draw.line(P(755, 256), P(798, 197), stroke: st(ink, 1.6pt))
  draw.line(P(798, 197), P(900, 197), stroke: st(ink, 1.6pt))
  // 虚线响应：更陡、更高
  draw.line(P(755, 256), P(798, 97), stroke: st(ink, 1.8pt, dash: dotline))
  draw.line(P(798, 97), P(908, 97), stroke: st(ink, 1.8pt, dash: dotline))
})
