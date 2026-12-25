// 图 6.19 已执行时间与服务曲线上下界（±1）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 345 / 781, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(781, 345, wcm: 14)
  bg()
  arr(60, 300, 760, 300, lw: 0.9, scale: 0.35)
  arr(60, 300, 60, 40, lw: 0.9, scale: 0.35)
  txt(770, 300, $t$, px: 21, style: "italic")
  txt(60, 30, [executed time], px: 20)
  // 虚线包络
  pl(((60, 290), (720, 70)), lw: 0.8, dash: (5pt, 3pt))
  pl(((60, 280), (730, 60)), lw: 0.8, dash: (5pt, 3pt))
  // 黑色阶梯实际执行
  let st = ((60, 285), (180, 285), (180, 240), (260, 240), (260, 220), (340, 220), (340, 180), (430, 180), (430, 150), (520, 150), (520, 110), (620, 110), (620, 80), (720, 80))
  pl(st, lw: 1.1)
  // ±1 箭头
  arr(530, 110, 530, 90, lw: 0.8, both: true, scale: 0.25)
  txt(560, 130, [+/- 1], px: 21)
  // 服务曲线
  pl(((60, 280), (430, 160), (720, 70)), stroke: red, lw: 0.9, dash: (4pt, 2pt))
})
