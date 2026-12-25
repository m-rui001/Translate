// 图 11.18 Howards Pass 矿床硫化物硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 730 / 1484, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1484
#let H = 730
#let u = 15cm / W
#let y = rgb("#e8e85a")
#let o = rgb("#f0b040")
#let b = rgb("#4aa0c8")
#context canvas({
  bg(u, W, H)
  let x0 = 300; let w = 1160; let xmin = -50; let xmax = 70
  let fx(v) = x0 + (v - xmin) / (xmax - xmin) * w
  box_rows(u, x0, 15, w, 660, xmin, xmax, (
    ([原位黄铁矿 1], -17.6, -16.0, -15.0, -13.5, -8.0, y, -15.0, [n=65], (-5.6,)),
    ([原位黄铁矿 2a], 11.0, 13.0, 22.5, 36.0, 43.5, y, 22.5, [n=28], ()),
    ([原位黄铁矿 2b], 10.5, 15.5, 22.5, 26.5, 42.5, y, 20.2, [n=33], ()),
    ([原位黄铁矿 3], 14.0, 16.0, 18.5, 21.0, 25.0, y, 18.2, [n=42], (7.8, 8.5)),
    ([原位方铅矿], 14.0, 20.5, 21.5, 25.0, 26.5, b, 21.7, [n=13], ()),
    ([全岩闪锌矿], 11.0, 16.5, 18.0, 21.0, 22.0, o, 18.2, [n=33], ()),
    ([全岩方铅矿], 8.5, 10.2, 12.5, 15.0, 17.0, b, 12.8, [n=19], ())),
    xlabel: [], xstep: 10)
  for (x, lab) in ((8, "100°C"), (11.5, "150°C"), (15.5, "200°C"), (19.0, "250°C")) {
    ln(u, fx(x), 15, fx(x), 675, c: rgb("#4a7ac8"), w: 1.5pt, dash: "dashed")
    if lab != "100°C" { txt(u, fx(x) + 4, 75, lab, size: 13pt, rot: -90deg) }
  }
  ln(u, fx(27.5), 15, fx(27.5), 675, c: rgb("#2b6cb0"), w: 6pt)
  ar(u, fx(27.5) + 130, 85, fx(27.5) + 10, 85, w: 2pt)
  txt(u, fx(27.5) + 145, 85, [海水硫酸盐], size: 16pt, anchor: "west")
  txt(u, x0 + w/2, 715, [$δ^(34)"S"$ (‰)], size: 18pt)
})
