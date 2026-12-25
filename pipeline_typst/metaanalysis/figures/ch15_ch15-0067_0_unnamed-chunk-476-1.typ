// ============================================================
// 图 15.x 诊断准确性研究偏倚风险条形图（QUADAS-2）
// 原图：ch15_ch15-0067_0_unnamed-chunk-476-1.png（1728×480）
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
    ("Patient selection", (0.79, 0.18, 0.03)),
    ("Index test", (0.33, 0.57, 0.1)),
    ("Reference standard", (0.35, 0.61, 0.04)),
    ("Flow and timing", (0.35, 0, 0.65))
)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisBars(k, W, H, rows, (rgb("#00c000"), rgb("#f0f000"), rgb("#c00000")), ("Low risk of bias", "Some concerns", "High risk of bias"), title: none)
})
