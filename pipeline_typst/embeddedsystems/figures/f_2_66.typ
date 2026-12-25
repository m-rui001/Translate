// 图 2.66 进程与共享资源层次（G、p1–p3、L/R 与 g1/g2）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 372 / 678, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(678, 372, wcm: 14)
  bg()
  // 外层圆角大框
  rect(16, 16, 662, 356, fill: white, stroke: ink, lw: 1.2, radius: 0.6cm)
  txt(40, 60, [G], px: 24)
  // 上方资源：L/R 椭圆、p2 竖条
  ell(345, 68, 47, 30, fill: white, stroke: ink, lw: 0.9)
  txt(326, 68, [L], px: 22)
  txt(364, 68, [R], px: 22)
  ell(345, 150, 44, 24, fill: white, stroke: ink, lw: 0.9)
  ln(320, 150, 372, 150, lw: 0.8)
  // 竖直通道
  for x in (78, 545) {
    rect(x - 10, 30, x + 10, 112, fill: white, stroke: ink, lw: 0.8)
    txt(x, 70, [p1], px: 19)
    txt(x, 96, [p2], px: 19)
  }
  txt(120, 54, [p1], px: 19)
  txt(572, 50, [p2], px: 19)
  // 左右下栏框
  rect(96, 206, 342, 300, fill: white, stroke: ink, lw: 0.9, radius: 0.2cm)
  rect(370, 206, 616, 300, fill: white, stroke: ink, lw: 0.9, radius: 0.2cm)
  for i in range(3) {
    ln(140 + i * 66, 210, 140 + i * 66, 245, lw: 0.8)
    txt(140 + i * 66, 228, [p#(i + 1)], px: 18)
    ln(414 + i * 66, 210, 414 + i * 66, 245, lw: 0.8)
    txt(414 + i * 66, 228, [p#(i + 1)], px: 18)
  }
  // 栏内 g1/g2 小框
  rect(106, 256, 322, 292, fill: white, stroke: ink, lw: 0.8)
  txt(126, 274, [g1], px: 20, anchor: "west")
  rect(380, 256, 606, 292, fill: white, stroke: ink, lw: 0.8)
  txt(400, 274, [g2], px: 20, anchor: "west")
  // 连接线：p1/p2 通道至 L/R 与栏
  pl(((88, 112), (88, 126), (118, 126), (118, 206)), lw: 0.9)
  pl(((296, 96), (296, 132), (325, 132)), lw: 0.9)
  pl(((535, 112), (535, 126), (570, 126), (570, 206)), lw: 0.9)
  pl(((392, 84), (545, 84)), lw: 0.9)
  pl(((392, 68), (520, 68), (520, 126), (535, 126)), lw: 0.9)
  pl(((345, 174), (345, 190), (232, 190), (232, 206)), lw: 0.9)
  pl(((345, 174), (345, 190), (480, 190), (480, 206)), lw: 0.9)
  // 阴影/底部装饰
  pl(((96, 324), (616, 324)), lw: 0.8)
  pl(((96, 336), (616, 336)), lw: 0.8)
})
