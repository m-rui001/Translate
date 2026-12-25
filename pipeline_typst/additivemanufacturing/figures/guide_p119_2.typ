// =====================================================================
// 指南卡 CAD 图 guide_p119_2 —— L 形支架（悬臂圆柱 d1 与竖直圆柱 d2）
// 原图：figures/guide_p119_2.jpg（325×318）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_gkit.typ": lbracket

#let W = 325
#let H = 318
#let kit = kit(W, H, wcm: 8.0)
#let (P, u) = (kit.P, kit.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 图形主体位于上半部，下方留白与原图一致
  lbracket(P)
})
