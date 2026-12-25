// 图 2.28 进程与消息队列（process 1/2/3 及队列缓冲）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 249 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 249, wcm: 14)
  bg()
  // 八边形进程框
  let proc(x0, y0, x1, y1, lab) = {
    let c = 18
    pl(((x0 + c, y0), (x1 - c, y0), (x1, y0 + c), (x1, y1 - c), (x1 - c, y1), (x0 + c, y1), (x0, y1 - c), (x0, y0 + c)), close: true, stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 18)
  }
  proc(8, 30, 178, 92, [process 1])
  proc(30, 160, 192, 222, [process 2])
  proc(510, 40, 678, 102, [process 3])

  // 队列（开口向上的 U 形 + 三条水平线）
  let queue(x0, y0, x1, y1) = {
    pl(((x0, y0), (x0, y1), (x1, y1), (x1, y0)), lw: 0.8)
    ln(x0 + 8, y0 + 12, x1 - 8, y0 + 12, lw: 0.7)
    ln(x0 + 8, y0 + 22, x1 - 8, y0 + 22, lw: 0.7)
    ln(x0 + 8, y0 + 32, x1 - 8, y0 + 32, lw: 0.7)
  }
  queue(215, 78, 300, 120)    // 上方队列
  queue(230, 235, 320, 276)   // 下方队列
  queue(400, 150, 488, 192)   // 右侧队列

  // process 1 -> 上方队列（弧线）
  curve(((178, 72), (210, 55), (250, 58), (265, 72)), lw: 0.8)
  arr(263, 70, 265, 76, lw: 0.8, scale: 0.3)
  // process 1 -> 右侧队列（大弧线）
  curve(((178, 45), (260, 18), (380, 40), (430, 110), (430, 150)), lw: 0.8)
  arr(430, 148, 432, 156, lw: 0.8, scale: 0.3)
  // process 2 -> 上方队列（长斜线）
  curve(((192, 175), (250, 120), (300, 105), (340, 120), (345, 80)), lw: 0.8)
  arr(345, 84, 345, 76, lw: 0.8, scale: 0.3)
  // process 2 -> 下方队列
  curve(((192, 200), (220, 205), (238, 218), (248, 232)), lw: 0.8)
  arr(246, 230, 250, 236, lw: 0.8, scale: 0.3)
  // 下方队列 -> process 3
  curve(((320, 255), (380, 270), (430, 250), (480, 190), (525, 115)), lw: 0.8)
  arr(523, 118, 528, 110, lw: 0.8, scale: 0.3)
  // 右侧队列 -> process 3
  curve(((470, 192), (490, 185), (505, 160), (520, 130)), lw: 0.8)
  arr(518, 132, 523, 124, lw: 0.8, scale: 0.3)
})
