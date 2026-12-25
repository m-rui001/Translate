// 图 7.18 动态电压/频率缩放：10^9 周期 @50 MHz 能耗 40 J 与截止期
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 164 / 440, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(440, 164, wcm: 12)
  bg()
  // 坐标轴
  arr(55, 130, 420, 130, lw: 0.9, scale: 0.3)
  arr(55, 130, 55, 20, lw: 0.9, scale: 0.3)
  txt(66, 30, [$10^9$ cycles\@50 MHz], px: 20)
  txt(60, 56, [$V^2$], px: 18)
  txt(28, 60, $5^2$, px: 17)
  txt(28, 92, $4^2$, px: 17)
  txt(24, 126, $2.5^2$, px: 17)
  // 红色矩形：0..~350 宽，高度 5^2
  rect(60, 62, 360, 128, fill: rgb("#e03030"), stroke: ink, lw: 0.8)
  // 截止期箭头
  arr(400, 130, 400, 60, lw: 0.9, scale: 0.3)
  txt(366, 50, [40 J], px: 20)
  txt(400, 96, [deadline], px: 18)
})
