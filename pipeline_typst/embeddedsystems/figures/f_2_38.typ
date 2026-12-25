// 图 2.38 两个任务通过 FIFO 通道交换数据（v 与 u）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 212 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 212, wcm: 14)
  bg()
  // 两个任务圆
  circ(62, 108, 48, fill: white, lw: 0.9)
  txt(62, 108, $tau_1$, px: 30)
  circ(392, 108, 48, fill: white, lw: 0.9)
  txt(392, 108, $tau_2$, px: 30)
  // 上 FIFO：tau1 -> tau2
  rect(148, 52, 300, 94, fill: white, stroke: ink, lw: 0.9)
  txt(224, 73, [FIFO], px: 24)
  arr(100, 84, 146, 84, lw: 0.8, scale: 0.35)
  arr(302, 84, 352, 84, lw: 0.8, scale: 0.35)
  txt(224, 40, [v], px: 20, style: "italic")
  // 下 FIFO：tau2 -> tau1
  rect(148, 132, 300, 174, fill: white, stroke: ink, lw: 0.9)
  txt(224, 153, [FIFO], px: 24)
  arr(352, 144, 302, 144, lw: 0.8, scale: 0.35)
  arr(146, 144, 100, 144, lw: 0.8, scale: 0.35)
  txt(224, 190, [u], px: 20, style: "italic")
})
