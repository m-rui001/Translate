// 图 2.22 swap 状态机的另一种表述（两子状态 + 寄存器）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 437 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 437, wcm: 14)
  bg()
  rect(62, 62, 566, 268, fill: white, stroke: ink, lw: 0.9, radius: 0.25cm)
  rect(92, 36, 162, 62, fill: white, stroke: ink, lw: 0.8)
  txt(127, 49, [swap], px: 17, style: "italic")
  ln(313, 74, 313, 256, lw: 0.8, dash: (5pt, 4pt))

  let sub(x0) = {
    rect(x0, 138, x0 + 95, 192, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
    pl(((x0 + 20, 192), (x0 + 40, 223), (x0 + 75, 220), (x0 + 82, 198)), lw: 0.8)
    arr(x0 + 80, 202, x0 + 82, 196, lw: 0.8, scale: 0.3)
  }
  sub(108)
  sub(355)
  txt(210, 238, [e/a:=b], px: 17, style: "italic")
  txt(450, 238, [e/b:=a], px: 17, style: "italic")
  circ(100, 84, 5, fill: black, stroke: none)
  arr(104, 86, 140, 126, lw: 0.7, scale: 0.35)
  circ(345, 84, 5, fill: black, stroke: none)
  arr(349, 86, 385, 126, lw: 0.7, scale: 0.35)

  // 外部控制输入
  arr(678, 118, 568, 118, lw: 0.8, scale: 0.35)
  txt(612, 100, [/a:=1; b:=0], px: 17)

  // 寄存器硬件
  txt(430, 330, [clock], px: 16, style: "italic")
  ln(472, 326, 512, 326, lw: 0.7)
  circ(512, 326, 3, fill: black, stroke: none)
  pl(((512, 326), (512, 350), (600, 350)), lw: 0.7)
  pl(((512, 344), (530, 352), (560, 352)), lw: 0.7)
  rect(530, 360, 572, 404, fill: white, stroke: ink, lw: 0.7)
  txt(548, 382, [D], px: 16)
  rect(636, 360, 678, 404, fill: white, stroke: ink, lw: 0.7)
  txt(654, 382, [D], px: 16)
  pl(((530, 364), (538, 370), (530, 376)), lw: 0.6)
  pl(((636, 364), (644, 370), (636, 376)), lw: 0.6)
  ln(512, 356, 530, 356, lw: 0.6)
  ln(512, 370, 636, 370, lw: 0.6)
  ln(560, 390, 560, 424, lw: 0.7)
  txt(582, 412, [a], px: 16, style: "italic")
  ln(666, 390, 666, 424, lw: 0.7)
  txt(682, 412, [b], px: 16, style: "italic")
})
