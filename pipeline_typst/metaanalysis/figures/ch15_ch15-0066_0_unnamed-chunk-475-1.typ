// ============================================================
// 图 15.x 四分类风险偏倚加权条形图（含 Critical）
// 原图：ch15_ch15-0066_0_unnamed-chunk-475-1.png（1728×576）
// robvis 加权百分比条形图，由 _robvis.typ 的 bars() 统一绘制。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_robvis.typ": robvisBars

#let W = 1728
#let H = 576
#let k = kit(W, H, wcm: 16.0)
#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
    ("Bias arising from the randomization process", (0.07, 0.11, 0.02, 0.8)),
    ("Bias due to deviations from intended interventions", (0.23, 0.6, 0.13, 0.04)),
    ("Bias due to missing outcome data", (0.2, 0.68, 0.02, 0.1)),
    ("Bias in measurement of the outcome", (0.09, 0, 0.56, 0.35)),
    ("Bias in selection of the reported result", (0.24, 0.05, 0.03, 0.68)),
    ("Overall", (0.22, 0.21, 0.53, 0.04))
)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisBars(k, W, H, rows, (rgb("#00c000"), rgb("#f0f000"), rgb("#cc0000"), rgb("#800000")), ("Low risk of bias", "Moderate risk of bias", "Serious risk of bias", "Critical risk of bias"), title: none)
})
