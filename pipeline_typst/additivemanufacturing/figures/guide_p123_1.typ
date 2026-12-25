// =====================================================================
// 指南卡 CAD 图 guide_p123_1 —— 带顶面圆孔 v 与正面圆孔 h 的方块
// 原图：figures/guide_p123_1.jpg（325×305）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_gkit.typ": blockholes

#let W = 325
#let H = 305
#let kit = kit(W, H, wcm: 8.0)
#let (P, u) = (kit.P, kit.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  blockholes(P)
})
