// =====================================================================
// 指南卡 CAD 图 guide_p118_1 —— 带圆孔与角度 α 的楔形板
// 原图：figures/guide_p118_1.jpg（324×172）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_gkit.typ": triplate

#let W = 324
#let H = 172
#let kit = kit(W, H, wcm: 8.0)
#let (P, u) = (kit.P, kit.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  triplate(P)
})
