// =====================================================================
// 图 lcp_brick_normal_force —— LCP 砖块法向接触力示意
// 原图：figures/lcp_brick_normal_force.jpg（590×353）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 590
#let H = 353
#let k = kit(W, H, wcm: 9.0)
#let (P, rect, ln, arr, pl, txt) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt)

#set page(width: 9.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ln((40, 300), (550, 300), stroke: st(ink, 2pt))
  pl(((190, 170), (400, 170), (400, 300), (190, 300)), fill: white, stroke: st(ink, 2.5pt), close: true)
  txt(295, 235, [$m$], size: 13pt)
  arr((295, 295), (295, 150), col: rgb("#2ca02c"), t: 2.6pt, scale: 0.55)
  txt(320, 160, [$f_n$], size: 13pt, fill: rgb("#2ca02c"))
  arr((295, 295), (295, 220), col: rgb("#1565c0"), t: 2.2pt, scale: 0.55)
})
