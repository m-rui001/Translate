// ============================================================
// 图 15.x 12 项研究四等级风险偏倚交通灯图（含 Critical）
// 原图：ch15_ch15-0098_0_unnamed-chunk-484-1.png（1920×2112）
// robvis 交通灯图（逐研究偏倚风险判断），由 _robvis.typ 的 tl() 统一绘制。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_robvis.typ": robvisTl

#let W = 1920
#let H = 2112
#let k = kit(W, H, wcm: 13.5)
#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
    ("C", "L", "C", "C", "L", "L", "S", "C"),
    ("M", "L", "L", "C", "L", "M", "L", "L"),
    ("M", "L", "M", "C", "C", "L", "S", "S"),
    ("L", "L", "S", "C", "M", "L", "C", "L"),
    ("S", "S", "L", "L", "M", "L", "M", "S"),
    ("C", "S", "M", "C", "C", "M", "S", "S"),
    ("C", "M", "M", "S", "C", "S", "S", "M"),
    ("C", "M", "L", "L", "L", "L", "C", "M"),
    ("C", "L", "S", "L", "L", "S", "L", "L"),
    ("M", "L", "C", "S", "M", "M", "S", "L"),
    ("M", "S", "M", "C", "S", "L", "C", "S"),
    ("C", "C", "L", "C", "C", "C", "C", "C"),
)
#let doms = ("D1", "D2", "D3", "D4", "D5", "D6", "D7",)
#let pal = ("L": (rgb("#00c000"), rgb("#1a1a1a"), "+"), "M": (rgb("#f0f000"), rgb("#1a1a1a"), "-"), "S": (rgb("#cc1010"), rgb("#1a1a1a"), "X"), "C": (rgb("#800000"), rgb("#ffffff"), "!"))
#let notes = ("D1: Bias due to confounding.", "D2: Bias due to selection of participants.", "D3: Bias in classification of interventions.", "D4: Bias due to deviations from intended interventions.", "D5: Bias due to missing data.", "D6: Bias in measurement of outcomes.", "D7: Bias in selection of the reported result.",)
#let legend = (("C", "Critical"), ("S", "Serious"), ("M", "Moderate"), ("L", "Low"),)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisTl(k, W, H, rows, doms, pal, ("C", "S", "M", "L"), notes: notes, legend: legend)
})
