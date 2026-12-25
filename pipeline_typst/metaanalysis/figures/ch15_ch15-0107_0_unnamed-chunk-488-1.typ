// ============================================================
// 图 15.x 9 项研究风险偏倚交通灯图（品红主题，高风险为实心圆）
// 原图：ch15_ch15-0107_0_unnamed-chunk-488-1.png（1536×1728）
// robvis 交通灯图（逐研究偏倚风险判断），由 _robvis.typ 的 tl() 统一绘制。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_robvis.typ": robvisTl

#let W = 1536
#let H = 1728
#let k = kit(W, H, wcm: 13.5)
#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
    ("L", "L", "L", "L", "L", "L"),
    ("M", "L", "L", "L", "L", "L"),
    ("M", "L", "M", "L", "L", "M"),
    ("L", "L", "H", "L", "M", "H"),
    ("H", "H", "L", "L", "M", "L"),
    ("L", "H", "M", "L", "L", "M"),
    ("L", "M", "M", "H", "L", "M"),
    ("L", "M", "L", "L", "L", "L"),
    ("L", "L", "H", "L", "L", "H"),
)
#let doms = ("D1", "D2", "D3", "D4", "D5",)
#let pal = ("L": (rgb("#f02fd0"), rgb("#1a1a1a"), "+"), "M": (rgb("#b8f030"), rgb("#1a1a1a"), "-"), "H": (rgb("#000000"), rgb("#000000"), ""))
#let notes = ("D1: Bias due to randomisation.", "D2: Bias due to deviations from intended intervention.", "D3: Bias due to missing data.", "D4: Bias due to outcome measurement.", "D5: Bias due to selection of reported result.",)
#let legend = (("L", "Low"), ("M", "Some concerns"), ("H", "High"),)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisTl(k, W, H, rows, doms, pal, ("L", "M", "H"), notes: notes, legend: legend)
})
