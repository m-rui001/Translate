// 图 2.21 swap 状态机与其寄存器硬件实现（a、b 交换）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 398 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 398, wcm: 14)
  bg()
  // swap 外层状态框
  rect(12, 46, 512, 266, fill: white, stroke: ink, lw: 0.9, radius: 0.25cm)
  rect(42, 20, 112, 46, fill: white, stroke: ink, lw: 0.8)
  txt(77, 33, [swap], px: 17, style: "italic")
  ln(253, 58, 253, 252, lw: 0.8, dash: (5pt, 4pt))

  // 两个子状态（圆角矩形）及其自环
  let sub(x0) = {
    rect(x0, 130, x0 + 95, 184, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
    // 自环：从右下返回左下/右上
    pl(((x0 + 20, 184), (x0 + 40, 215), (x0 + 75, 212), (x0 + 82, 190)), lw: 0.8)
    arr(x0 + 80, 194, x0 + 82, 188, lw: 0.8, scale: 0.3)
  }
  sub(48)
  sub(295)
  txt(150, 230, [e/a:=b], px: 17, style: "italic")
  txt(390, 230, [e/b:=a], px: 17, style: "italic")
  // 初始点与进入箭头
  circ(40, 76, 5, fill: black, stroke: none)
  arr(44, 78, 80, 118, lw: 0.7, scale: 0.35)
  circ(285, 76, 5, fill: black, stroke: none)
  arr(289, 78, 325, 118, lw: 0.7, scale: 0.35)

  // 从外部进入：/a:=1; b:=0
  arr(672, 112, 514, 112, lw: 0.8, scale: 0.35)
  txt(598, 94, [/a:=1; b:=0], px: 17)

  // 右下角硬件：时钟与两个 D 触发器
  txt(428, 300, [clock], px: 16, style: "italic")
  ln(470, 296, 512, 296, lw: 0.7)
  circ(512, 296, 3, fill: black, stroke: none)
  ln(512, 296, 512, 312, lw: 0.7)
  pl(((512, 312), (530, 322), (560, 322)), lw: 0.7)
  pl(((512, 312), (512, 360), (600, 360)), lw: 0.7)
  // 两个触发器方框
  rect(530, 330, 572, 374, fill: white, stroke: ink, lw: 0.7)
  txt(548, 352, [D], px: 16)
  rect(636, 330, 678, 374, fill: white, stroke: ink, lw: 0.7)
  txt(654, 352, [D], px: 16)
  // 时钟三角与连线
  pl(((530, 334), (538, 340), (530, 346)), lw: 0.6)
  pl(((636, 334), (644, 340), (636, 346)), lw: 0.6)
  ln(512, 326, 530, 326, lw: 0.6)
  ln(512, 340, 636, 340, lw: 0.6)
  ln(560, 360, 560, 390, lw: 0.7)
  txt(580, 378, [a], px: 16, style: "italic")
  ln(666, 360, 666, 390, lw: 0.7)
  txt(682, 378, [b], px: 16, style: "italic")
})
