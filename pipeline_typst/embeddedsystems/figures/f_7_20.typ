// 图 7.20 降压降频方案：10^9 周期 @40 MHz，能耗 25 J
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 196 / 453, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(453, 196, wcm: 12)
  bg()
  arr(55, 160, 420, 160, lw: 0.9, scale: 0.3)
  arr(55, 160, 55, 20, lw: 0.9, scale: 0.3)
  txt(66, 30, [$10^9$ cycles\@40 MHz], px: 19)
  txt(60, 56, [$V^2$], px: 17)
  txt(28, 60, $5^2$, px: 16)
  txt(28, 92, $4^2$, px: 16)
  txt(24, 126, $2.5^2$, px: 16)
  rect(60, 82, 380, 158, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  arr(400, 160, 400, 75, lw: 0.9, scale: 0.3)
  txt(320, 68, [25 J], px: 19)
  for t in (5, 10, 15, 20, 25) {
    txt(60 + t * 12, 180, str(t), px: 15)
  }
  txt(330, 180, [t [s]], px: 17)
})
