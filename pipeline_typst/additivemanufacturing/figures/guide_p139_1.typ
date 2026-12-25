// =====================================================================
// 指南卡 CAD 图 guide_p139_1 —— 带外螺纹的螺柱（法兰底座）
// 原图：figures/guide_p139_1.jpg（285×272）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_gkit.typ": thread

#let W = 285
#let H = 272
#let kit = kit(W, H, wcm: 8.0)
#let (P, u) = (kit.P, kit.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  thread(P)
})
