// =====================================================================
// 指南卡 CAD 图 guide_p138_2 —— 带竖立长筋 w 与竖直圆柱 d4 的底板
// 原图：figures/guide_p138_2.jpg（324×231）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_gkit.typ": ribplate

#let W = 324
#let H = 231
#let kit = kit(W, H, wcm: 8.0)
#let (P, u) = (kit.P, kit.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  ribplate(P)
})
