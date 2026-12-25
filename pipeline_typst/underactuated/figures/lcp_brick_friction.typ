// =====================================================================
// 图 lcp_brick_friction —— LCP 砖块受摩擦力的手绘示意
// 原图：figures/lcp_brick_friction.jpg（571×332）
// 砖块位于地面，红色摩擦力与绿色法向力箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 571
#let H = 332
#let k = kit(W, H, wcm: 9.0)
#let (P, rect, circle, ln, arr, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.txt)

#set page(width: 9.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 地面
  ln((40, 280), (530, 280), stroke: st(ink, 2pt))
  // 砖块
  pl(((180, 170), (390, 170), (390, 280), (180, 280)), fill: white, stroke: st(ink, 2.5pt), close: true)
  txt(285, 225, [$m$], size: 13pt)
  // 力箭头
  arr((285, 275), (285, 190), col: rgb("#2ca02c"), t: 2.4pt, scale: 0.55)
  txt(305, 185, [$f_n$], size: 12pt, fill: rgb("#2ca02c"))
  arr((285, 275), (380, 275), col: rgb("#d62728"), t: 2.4pt, scale: 0.55)
  txt(390, 262, [$f_t$], size: 12pt, fill: rgb("#d62728"))
})
