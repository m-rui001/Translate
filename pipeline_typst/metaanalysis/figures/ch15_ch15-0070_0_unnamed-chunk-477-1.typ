// ============================================================
// 图 15.x 风险偏倚评估加权条形图（含总体）
// 原图：ch15_ch15-0070_0_unnamed-chunk-477-1.png（1728×480）
// robvis 加权百分比条形图，由 _robvis.typ 的 bars() 统一绘制。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_robvis.typ": robvisBars

#let W = 1728
#let H = 480
#let k = kit(W, H, wcm: 16.0)
#set page(width: 16.0cm, height: 16.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
    ("Bias arising from the randomization process", (0.85, 0.11, 0.04)),
    ("Bias due to deviations from intended interventions", (0.24, 0.7, 0.06)),
    ("Bias due to missing outcome data", (0.27, 0.69, 0.04)),
    ("Bias in measurement of the outcome", (0.37, 0.63, 0)),
    ("Bias in selection of the reported result", (0.9, 0.06, 0.04)),
    ("Overall", (0.28, 0.69, 0.03))
)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisBars(k, W, H, rows, (rgb("#00c000"), rgb("#f0f000"), rgb("#c00000")), ("Low risk of bias", "Some concerns", "High risk of bias"), title: none)
})
