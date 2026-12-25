// =====================================================================
// 图 5.3 —— 健康生成模型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_5_3.png（1500×1609 px）
// 与图 3.1 相同，底部另有脚注
// “The salutogenic model of health   Antonovsky's 1979 book.”。
// 共用 antonovsky_model.typ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "antonovsky_model.typ": antonovsky-model, P

#let W = 15.0
#set page(width: W * 1cm, height: 1609 * (W / 1500) * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#canvas({
  draw.rect(P(0, 0), P(1500, 1609), fill: white, stroke: none)
  antonovsky-model(footer: true)
})
