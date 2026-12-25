// ============================================================
// 图 15.x 12 项诊断研究风险偏倚交通灯图
// 原图：ch15_ch15-0099_0_unnamed-chunk-485-1.png（1536×2112）
// robvis 交通灯图（逐研究偏倚风险判断），由 _robvis.typ 的 tl() 统一绘制。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit
#import "_robvis.typ": robvisTl

#let W = 1536
#let H = 2112
#let k = kit(W, H, wcm: 13.5)
#set page(width: 13.5cm, height: 13.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
    ("L", "L", "L", "L", "L"),
    ("M", "L", "L", "L", "M"),
    ("M", "L", "M", "L", "M"),
    ("L", "L", "H", "L", "H"),
    ("H", "H", "L", "L", "H"),
    ("L", "H", "M", "L", "L"),
    ("L", "M", "M", "H", "L"),
    ("L", "M", "L", "L", "L"),
    ("L", "L", "H", "L", "L"),
    ("M", "L", "L", "H", "M"),
    ("M", "H", "M", "L", "M"),
    ("L", "L", "L", "L", "L"),
)
#let doms = ("D1", "D2", "D3", "D4",)
#let pal = ("L": (rgb("#00c000"), rgb("#1a1a1a"), "+"), "M": (rgb("#f0f000"), rgb("#1a1a1a"), "-"), "H": (rgb("#cc1010"), rgb("#1a1a1a"), "X"))
#let notes = ("D1: Patient selection.", "D2: Index test.", "D3: Reference standard.", "D4: Flow & timing.",)
#let legend = (("L", "Low"), ("M", "Some concerns"), ("H", "High"),)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisTl(k, W, H, rows, doms, pal, ("L", "M", "H"), notes: notes, legend: legend)
})
