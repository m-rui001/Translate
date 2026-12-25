// =====================================================================
// 图 56.2 —— 数字生活世界中的健康生成模型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_56_2.png（1500×1612 px）
// 在图 3.1 的模型框图左侧叠加绿色椭圆（数字生活世界），其余相同。
// 共用 antonovsky_model.typ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "antonovsky_model.typ": antonovsky-model, P

#let W = 15.0
#set page(width: W * 1cm, height: 1612 * (W / 1500) * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#canvas({
  draw.rect(P(0, 0), P(1500, 1612), fill: white, stroke: none)
  antonovsky-model(digital: true, footer: true)
})
