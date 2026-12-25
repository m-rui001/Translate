// =====================================================================
// 图 3.1 —— Antonovsky 的健康生成模型（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_3_1.png（1500×1609 px）
// 上方为模型框图，下方为 Key to Figure 1 双栏说明；
// 与图 5.3 内容相同（图 5.3 多一行脚注），共用 antonovsky_model.typ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "antonovsky_model.typ": antonovsky-model, P

#let W = 15.0
#set page(width: W * 1cm, height: 1609 * (W / 1500) * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#canvas({
  draw.rect(P(0, 0), P(1500, 1609), fill: white, stroke: none)
  antonovsky-model()
})
