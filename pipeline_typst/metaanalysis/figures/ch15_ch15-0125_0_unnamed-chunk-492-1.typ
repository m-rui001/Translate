// ============================================================
// 图 15.x 9 项研究七域风险偏倚交通灯图
// 原图：ch15_ch15-0125_0_unnamed-chunk-492-1.png（1920×2112）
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
    ("L", "M", "L", "L", "L", "L", "L", "L"),
    ("L", "L", "M", "L", "L", "L", "L", "L"),
    ("L", "L", "L", "M", "L", "L", "L", "L"),
    ("L", "L", "L", "L", "L", "M", "L", "M"),
    ("M", "L", "L", "L", "M", "L", "L", "M"),
    ("L", "L", "L", "L", "L", "L", "M", "H"),
    ("L", "M", "L", "L", "L", "M", "L", "M"),
    ("L", "L", "M", "L", "L", "L", "L", "L"),
    ("L", "L", "L", "M", "L", "L", "L", "M"),
)
#let doms = ("D1", "D2", "D3", "D4", "D5", "D6", "D7",)
#let pal = ("L": (rgb("#00c000"), rgb("#1a1a1a"), "+"), "M": (rgb("#f0f000"), rgb("#1a1a1a"), "-"), "H": (rgb("#cc1010"), rgb("#1a1a1a"), "X"))
#let notes = ("D1: Random sequence generation.", "D2: Allocation concealment.", "D3: Blinding of participants and personnel.", "D4: Blinding of outcome assessment.", "D5: Incomplete outcome data.", "D6: Selective reporting.", "D7: Other sources of bias.",)
#let legend = (("L", "Low"), ("M", "Some concerns"), ("H", "High"),)

#context canvas({
  draw.rect((k.P)(0, 0), (k.P)(W, H), fill: white, stroke: none)
  robvisTl(k, W, H, rows, doms, pal, ("L", "M", "H"), notes: notes, legend: legend)
})
