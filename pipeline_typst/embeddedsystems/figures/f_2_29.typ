// 图 2.29 BLOCK B1：信号声明与两个进程之间的通道 Sw1/Sw2
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 224 / 1024, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1024, 224, wcm: 14)
  bg()
  // BLOCK B1 外框
  rect(10, 10, 990, 212, fill: white, stroke: ink, lw: 0.9)
  txt(48, 45, [BLOCK B1], px: 22, anchor: "west")
  // 信号声明便笺（右上角折角）
  pl(((48, 100), (255, 100), (255, 155), (272, 172), (272, 185), (48, 185)), close: true, stroke: ink, lw: 0.8)
  pl(((255, 155), (272, 172), (255, 172)), close: true, stroke: ink, lw: 0.7)
  txt(80, 150, [Signal A, B;], px: 20, anchor: "west")

  // process P1、P2 八边形
  let proc(x0, y0, x1, y1, lab) = {
    let c = 22
    pl(((x0 + c, y0), (x1 - c, y0), (x1, y0 + c), (x1, y1 - c), (x1 - c, y1), (x0 + c, y1), (x0, y1 - c), (x0, y0 + c)), close: true, stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 21)
  }
  proc(340, 22, 580, 108, [process P1])
  proc(700, 22, 940, 108, [process P2])

  // P1 -> P2：通道 Sw1，信号 [A,B]
  arr(580, 68, 696, 68, lw: 0.8, scale: 0.4)
  txt(638, 44, [[A,B]], px: 20)
  txt(638, 96, [Sw1], px: 20)

  // P1 向下输出：Sw2，信号 [A]
  arr(460, 108, 460, 210, lw: 0.8, scale: 0.4)
  txt(430, 136, [Sw2], px: 20)
  txt(505, 136, [[A]], px: 20)

  // P2 向右输出
  arr(940, 68, 1000, 68, lw: 0.8, scale: 0.4)
})
