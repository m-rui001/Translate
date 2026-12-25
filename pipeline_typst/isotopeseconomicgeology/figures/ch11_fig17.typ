// 图 11.17 Tom/Jason 矿床层状硫化物与重晶石硫同位素箱线图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 838 / 1484, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1484
#let H = 838
#let u = 15cm / W
#let y = rgb("#e8e85a")
#let o = rgb("#f0b040")
#let b = rgb("#4aa0c8")
#let g = rgb("#a8d878")
#context canvas({
  bg(u, W, H)
  let x0 = 420; let w = 1040; let xmin = -40; let xmax = 40
  let fx(v) = x0 + (v - xmin) / (xmax - xmin) * w
  box_rows(u, x0, 15, w, 760, xmin, xmax, (
    ([全岩黄铁矿 76-17 孔], -5.0, -2.8, 1.0, 2.2, 2.7, y, -0.5, [n=18], ()),
    ([全岩黄铁矿 TYK5 孔], -3.2, -1.2, 2.8, 6.0, 6.8, y, 1.8, [n=18], ()),
    ([原位重晶石-I], 20.0, 20.2, 22.0, 26.0, 26.8, g, 22.0, [n=62], ()),
    ([原位重晶石-II], 20.2, 21.2, 22.0, 22.8, 27.0, g, 22.2, [n=86], (24.5, 25.8, 26.5)),
    ([原位重晶石-III], 19.5, 21.0, 22.2, 24.0, 25.0, g, 22.2, [n=36], (19.8, 20.4, 20.8)),
    ([原位黄铁矿-I], -27.0, -25.0, -24.0, -22.0, -20.5, y, -23.8, [n=9], ()),
    ([原位黄铁矿-IIa], 20.0, 21.0, 22.0, 23.0, 27.0, y, 22.0, [n=35], ()),
    ([原位黄铁矿-III], 8.4, 10.2, 11.0, 13.0, 20.0, y, 11.4, [n=80], (7.0, 14.8, 15.4, 16.0)),
    ([全岩闪锌矿 Jason], 9.8, 10.0, 11.4, 12.8, 13.2, o, 11.3, [n=3], ()),
    ([全岩方铅矿 Jason], 10.8, 11.0, 11.2, 11.6, 11.8, b, 11.2, [n=3], ())),
    xlabel: [], xstep: 10)
  // 温度虚线
  for (x, lab) in ((10, "150°C"), (13.2, "200°C")) {
    ln(u, fx(x), 15, fx(x), 775, c: rgb("#4a7ac8"), w: 1.5pt, dash: "dashed")
    txt(u, fx(x) + 4, 470, lab, size: 13pt, rot: -90deg)
  }
  // 海水硫酸盐
  ln(u, fx(24), 15, fx(24), 775, c: rgb("#2b6cb0"), w: 6pt)
  txt(u, fx(24) + 35, 560, [海水硫酸盐], size: 14pt, rot: -90deg)
  txt(u, fx(-27) + 40, 615, [(Gardner & Hutcheon 1985)], size: 10pt)
  txt(u, x0 + w/2, 825, [$δ^(34)"S"$ (‰)], size: 18pt)
})
