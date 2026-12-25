// 图 2.16 答录机状态图：on/off 与线路/按键监视
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 477 / 824, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(824, 477, wcm: 14)
  bg()
  // 最外层 answering-machine 圆角框
  rect(14, 12, 812, 464, fill: white, stroke: ink, lw: 0.9, radius: 0.25cm)
  rect(28, 0, 252, 30, fill: white, stroke: ink, lw: 0.8)
  txt(140, 15, [answering-machine], px: 17, style: "italic")

  // on 状态框
  rect(62, 44, 110, 86, fill: white, stroke: ink, lw: 0.8)
  txt(86, 65, [on], px: 17, style: "italic")
  // on 内部：line-monitoring / key-monitoring
  rect(22, 86, 802, 326, fill: white, stroke: ink, lw: 0.9, radius: 0.3cm)
  // 中间虚线分隔
  ln(432, 88, 432, 324, lw: 0.8, dash: (5pt, 4pt))
  txt(150, 104, [line-monitoring], px: 17, style: "italic")
  txt(532, 104, [key-monitoring], px: 17, style: "italic")

  // line-monitoring：Lwait 圆 + Lproc 圆角框
  circ(92, 194, 34, fill: white, lw: 0.8)
  txt(92, 194, [Lwait], px: 18, style: "italic")
  rect(286, 156, 392, 230, fill: white, stroke: ink, lw: 0.8, radius: 0.2cm)
  txt(339, 193, [Lproc], px: 18, style: "italic")
  // ring / hangup 弧线
  pl(((114, 164), (180, 130), (258, 146), (286, 168)), lw: 0.7)
  arr(284, 168, 290, 170, lw: 0.7, scale: 0.3)
  txt(160, 152, [ring], px: 16, style: "italic")
  pl(((290, 216), (220, 252), (130, 240), (112, 222)), lw: 0.7)
  arr(112, 222, 108, 218, lw: 0.7, scale: 0.3)
  txt(190, 232, [hangup], px: 16, style: "italic")
  txt(190, 254, [(caller)], px: 16, style: "italic")
  // 初始黑点 -> Lwait
  circ(92, 304, 6, fill: black, stroke: none)
  arr(92, 296, 92, 232, lw: 0.7, scale: 0.3)

  // key-monitoring：Kwait 圆 + Kproc 圆角框
  circ(508, 194, 34, fill: white, lw: 0.8)
  txt(508, 194, [Kwait], px: 18, style: "italic")
  rect(700, 156, 806, 230, fill: white, stroke: ink, lw: 0.8, radius: 0.2cm)
  txt(753, 193, [Kproc], px: 18, style: "italic")
  pl(((536, 162), (610, 128), (676, 146), (700, 166)), lw: 0.7)
  arr(698, 166, 704, 168, lw: 0.7, scale: 0.3)
  txt(615, 148, [key pressed], px: 16, style: "italic")
  txt(615, 170, [(excl. on/off)], px: 16, style: "italic")
  pl(((704, 218), (630, 250), (548, 238), (530, 222)), lw: 0.7)
  arr(530, 222, 526, 218, lw: 0.7, scale: 0.3)
  txt(640, 232, [done], px: 16, style: "italic")
  circ(508, 304, 6, fill: black, stroke: none)
  arr(508, 296, 508, 232, lw: 0.7, scale: 0.3)

  // off 状态与双向转换
  circ(418, 424, 26, fill: white, lw: 0.8)
  txt(418, 424, [off], px: 18, style: "italic")
  circ(350, 424, 6, fill: black, stroke: none)
  arr(357, 424, 390, 424, lw: 0.7, scale: 0.3)
  // on/off 双向箭头（穿过边界）
  arr(405, 360, 398, 396, lw: 0.7, scale: 0.3)
  arr(398, 396, 405, 360, lw: 0.7, scale: 0.3, both: false)
  txt(330, 366, [key-on], px: 17, style: "italic")
  txt(448, 366, [key-off], px: 17, style: "italic")
})
