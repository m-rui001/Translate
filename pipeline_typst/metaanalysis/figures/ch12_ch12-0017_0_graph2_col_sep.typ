// ============================================================
// 图 12.2 网络元分析：直接比较证据结构图（两项研究共享一个干预节点）
// 原图：ch12_ch12-0017_0_graph2_col_sep.png（1353×424）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1353
#let H = 424
#let k = kit(W, H, wcm: 12.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let nodec = rgb("#4472c4")
#let gcol = rgb("#1f4d1f")
#let ocol = rgb("#e07020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  ln((505, 133), (788, 133), stroke: st(ink, 1.8pt))
  ln((793, 150), (659, 318), stroke: st(ink, 1.8pt))
  dot(485, 133, 20, fill: nodec)
  dot(808, 133, 20, fill: nodec)
  dot(644, 335, 20, fill: nodec)

  txt(485, 102, [$A_i$], size: 24pt, fill: gcol)
  txt(808, 102, [$B_i$], size: 24pt, fill: gcol)
  txt(650, 78, [$hat(theta)_(i,A,B)$], size: 24pt, fill: gcol)
  txt(840, 170, [$B_j$], size: 24pt, fill: ocol)
  txt(672, 352, [$C_j$], size: 24pt, fill: ocol)
  txt(800, 268, [$hat(theta)_(j,C,B)$], size: 24pt, fill: ocol)
})
