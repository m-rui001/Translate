// 图 11.8 Teena 矿化区硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 794 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 794
#let u = 15cm / W
#context canvas({
  bg(u, W, H)
  box_rows(u, 340, 25, 1090, 610, -20, 40, (
    ([黄铁矿], -6, 28, 33, 37, 44, rgb("#e8e85a"), 32.5, [n=20], ()),
    ([闪锌矿], 26, 29, 31, 33, 38, rgb("#f0b040"), 31.2, [n=8], ()),
    ([方铅矿], 24, 28, 29, 30, 34, rgb("#4aa0c8"), 29.2, [n=6], ())),
    xlabel: [$δ^(34)"S"$ (‰)], xstep: 10)
})
