// 图 4.11 优先级天花板/多信号量时序
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 426 / 753, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(753, 426, wcm: 14)
  bg()
  // 顶部时间刻线与 P/V 标签
  for (x, lab) in ((130, "t1"), (220, "t2"), (310, "t3"), (400, "t4"), (490, "t5"), (580, "t6"), (660, "t7"), (720, "t8")) {
    ln(x, 30, x, 370, lw: 0.5, dash: (2pt, 3pt))
    txt(x, 400, lab, px: 16)
  }
  txt(745, 396, $t$, px: 18, style: "italic")
  // 三条轨迹
  let ys = (80, 160, 240, 320)
  for y in ys { ln(30, y, 744, y, lw: 0.7) }
  // 各级 P/V 箭头与临界区块
  arr(90, 80, 90, 50, lw: 0.7, scale: 0.25)
  txt(100, 54, $P(c)$, px: 15, style: "italic")
  rect(150, 72, 240, 88, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  txt(195, 110, [c], px: 16, style: "italic")
  arr(360, 80, 360, 50, lw: 0.7, scale: 0.25)
  txt(370, 54, $P(a)$, px: 15, style: "italic")
  arr(420, 80, 420, 50, lw: 0.7, scale: 0.25)
  txt(430, 54, $P(b)$, px: 15, style: "italic")
  rect(430, 72, 540, 88, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  txt(470, 110, [a,b], px: 15)
  arr(560, 80, 560, 50, lw: 0.7, scale: 0.25)
  txt(570, 54, $V(a)$, px: 15, style: "italic")
  arr(620, 80, 620, 50, lw: 0.7, scale: 0.25)
  txt(630, 54, $V(b)$, px: 15, style: "italic")
  // 中间行
  arr(250, 160, 250, 130, lw: 0.7, scale: 0.25)
  txt(260, 132, $P(c)$, px: 15, style: "italic")
  rect(280, 152, 360, 168, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  txt(320, 190, $P(c)$, px: 15, style: "italic")
  arr(370, 160, 370, 130, lw: 0.7, scale: 0.25)
  txt(380, 132, [b], px: 15)
  arr(500, 160, 500, 130, lw: 0.7, scale: 0.25)
  txt(510, 132, $V(b)$, px: 15, style: "italic")
  arr(540, 160, 540, 130, lw: 0.7, scale: 0.25)
  txt(550, 132, $(P(b))$, px: 15, style: "italic")
  // 第三行
  arr(150, 240, 150, 210, lw: 0.7, scale: 0.25)
  txt(160, 212, $P(a)$, px: 15, style: "italic")
  arr(210, 240, 210, 210, lw: 0.7, scale: 0.25)
  txt(220, 212, $P(b)$, px: 15, style: "italic")
  rect(210, 232, 330, 248, fill: rgb("#e8e8e8"), stroke: ink, lw: 0.7)
  txt(270, 270, [a,b], px: 15)
  arr(480, 240, 480, 210, lw: 0.7, scale: 0.25)
  txt(490, 212, $V(b)$, px: 15, style: "italic")
  arr(520, 240, 520, 210, lw: 0.7, scale: 0.25)
  txt(530, 212, $V(a)$, px: 15, style: "italic")
  // 优先级线
  txt(20, 320, [Priority], px: 16)
  txt(20, 344, [of $J_3$], px: 16)
  ln(110, 320, 744, 320, lw: 0.7)
  pl(((130, 350), (220, 350), (220, 330), (310, 330), (310, 350), (400, 350), (400, 330), (580, 330), (580, 350), (720, 350)), stroke: red, lw: 0.9)
})
