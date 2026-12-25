// 图 11.7 HYC、Ridge 与 Cooley 矿化硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1762 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1762
#let u = 15cm / W
#let y = rgb("#e8e85a")
#let o = rgb("#f0b040")
#let b = rgb("#4aa0c8")
#context canvas({
  bg(u, W, H)
  box_rows(u, 330, 20, 1100, 480, -20, 40, (
    ([HYC 黄铁矿 1], -10, 5, 7, 9, 15, y, 6, [n=54], ()),
    ([HYC 黄铁矿 2], -1, 6, 7.5, 8.5, 16, y, 7.2, [n=67], ()),
    ([HYC 闪锌矿], 3, 9, 10, 11, 16, o, 9.8, [n=23], ()),
    ([HYC 方铅矿], 8, 9.5, 10.5, 12, 17, b, 10.4, [n=9], ()),
    ([HYC 黄铁矿 3], 5, 7.5, 8.5, 10, 16, y, 8.2, [n=28], ())),
    xlabel: [$δ^(34)"S"$ (‰)], xstep: 10, ytitle: [HYC])
  box_rows(u, 330, 600, 1100, 480, -20, 40, (
    ([Ridge 黄铁矿], 2, 7, 8.5, 10, 15, y, 8, [n=16], ()),
    ([Ridge 闪锌矿], 4, 8, 9, 11, 14, o, 8.8, [n=8], ()),
    ([Ridge 方铅矿], 5, 8.2, 9.2, 10.5, 14, b, 9, [n=7], ())),
    xlabel: [$δ^(34)"S"$ (‰)], xstep: 10, ytitle: [Ridge])
  box_rows(u, 330, 1180, 1100, 480, -20, 40, (
    ([Cooley 黄铁矿], 4, 9, 10.5, 12, 20, y, 10.4, [n=22], ()),
    ([Cooley 闪锌矿], 7, 12, 13, 14.5, 22, o, 12.8, [n=14], ()),
    ([Cooley 方铅矿], 9, 12.5, 13.5, 15, 21, b, 13.4, [n=12], ())),
    xlabel: [$δ^(34)"S"$ (‰)], xstep: 10, ytitle: [Cooley])
})
