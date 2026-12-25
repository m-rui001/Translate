// =====================================================================
// 图 lcp_brick_sol_vectors —— LCP 解向量/速度分解示意
// 原图：figures/lcp_brick_sol_vectors.jpg（528×502）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 528
#let H = 502
#let k = kit(W, H, wcm: 9.0)
#let (P, rect, circle, ln, arr, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.txt)

#set page(width: 9.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 砖块与接触点
  pl(((130, 200), (400, 200), (400, 390), (130, 390)), fill: white, stroke: st(ink, 2.5pt), close: true)
  ln((60, 430), (470, 430), stroke: st(ink, 2pt))
  // 解向量分解
  arr((265, 390), (265, 120), col: rgb("#d62728"), t: 2.6pt, scale: 0.55)
  arr((265, 390), (380, 160), col: rgb("#2ca02c"), t: 2.4pt, scale: 0.55)
  arr((265, 390), (165, 260), col: rgb("#1f77b4"), t: 2.4pt, scale: 0.55)
  txt(285, 110, [$v_n$], size: 12pt, fill: rgb("#d62728"))
  txt(390, 150, [$v_t$], size: 12pt, fill: rgb("#2ca02c"))
  txt(140, 250, [$v$], size: 12pt, fill: rgb("#1f77b4"))
})
