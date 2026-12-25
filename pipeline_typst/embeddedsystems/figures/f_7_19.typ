// 图 7.19 不同频率/电压组合下的能耗对比（红色与黄色区）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 392 / 453, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(453, 392, wcm: 12)
  bg()
  // 上子图
  arr(55, 150, 420, 150, lw: 0.9, scale: 0.3)
  arr(55, 150, 55, 20, lw: 0.9, scale: 0.3)
  txt(66, 30, [$10^9$ cycles\@50 MHz], px: 19)
  txt(60, 56, [$V^2$], px: 17)
  txt(28, 60, $5^2$, px: 17)
  txt(28, 92, $4^2$, px: 16)
  txt(24, 126, $2.5^2$, px: 16)
  rect(60, 62, 350, 148, fill: rgb("#e03030"), stroke: ink, lw: 0.8)
  arr(400, 150, 400, 80, lw: 0.9, scale: 0.3)
  txt(366, 70, [40 J], px: 19)
  txt(400, 116, [deadline], px: 17)
  for t in (5, 10, 15, 20, 25) {
    txt(60 + t * 12, 170, str(t), px: 15)
  }
  txt(320, 170, [t [s]], px: 17)
  // 下子图
  arr(55, 340, 420, 340, lw: 0.9, scale: 0.3)
  arr(55, 340, 55, 210, lw: 0.9, scale: 0.3)
  txt(60, 224, [$V^2$], px: 17)
  txt(40, 250, [750M cycles \@ 50 MHz +], px: 17)
  txt(70, 270, [250M cycles \@ 25 MHz], px: 17)
  txt(28, 250, $5^2$, px: 16)
  txt(28, 282, $4^2$, px: 16)
  txt(24, 316, $2.5^2$, px: 16)
  rect(60, 252, 300, 338, fill: rgb("#e03030"), stroke: ink, lw: 0.8)
  rect(300, 252, 380, 338, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  arr(400, 340, 400, 250, lw: 0.9, scale: 0.3)
  txt(320, 240, [32.5 J], px: 19)
})
