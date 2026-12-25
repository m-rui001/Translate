// 图 2.63 七态抽象之上叠加上拉/下拉管（NMOS 电路与状态图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 658 / 400, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(400, 658, wcm: 10)
  bg()
  let c = rgb("#2b4fa8")
  // 顶部缩略七态图
  txt(180, 26, ['X'], px: 18)
  txt(148, 88, ['0'], px: 18)
  txt(212, 88, ['1'], px: 18)
  txt(180, 138, ['W'], px: 18)
  txt(148, 190, ['L'], px: 18)
  txt(212, 190, ['H'], px: 18)
  txt(180, 246, ['Z'], px: 18)
  arr(172, 38, 154, 76, col: c, lw: 0.7, scale: 0.3)
  arr(188, 38, 206, 76, col: c, lw: 0.7, scale: 0.3)
  arr(154, 100, 172, 126, col: c, lw: 0.7, scale: 0.3)
  arr(206, 100, 188, 126, col: c, lw: 0.7, scale: 0.3)
  arr(172, 150, 154, 178, col: c, lw: 0.7, scale: 0.3)
  arr(188, 150, 206, 178, col: c, lw: 0.7, scale: 0.3)
  arr(154, 202, 172, 234, col: c, lw: 0.7, scale: 0.3)
  arr(206, 202, 188, 234, col: c, lw: 0.7, scale: 0.3)
  // 右侧三个括号
  pl(((236, 76), (250, 76), (250, 100), (236, 100)), stroke: c, lw: 0.9)
  pl(((236, 128), (250, 128), (250, 152), (236, 152)), stroke: c, lw: 0.9)
  pl(((236, 178), (250, 178), (250, 202), (236, 202)), stroke: c, lw: 0.9)

  // 下方电路
  txt(26, 350, [VDD], px: 18, style: "italic")
  ln(70, 342, 330, 342, lw: 0.9)
  ln(300, 342, 300, 370, lw: 0.9)
  // 上拉管
  ln(292, 366, 292, 392, lw: 1.1)
  ln(280, 374, 280, 402, lw: 1.0)
  ln(280, 388, 40, 388, lw: 0.9)
  txt(20, 388, [pre], px: 14)
  // 中间节点
  ln(300, 392, 300, 470, lw: 0.9)
  circ(300, 430, 4, fill: black, stroke: none)
  ln(300, 430, 400, 430, lw: 0.9)
  // 下拉管
  ln(292, 466, 292, 492, lw: 1.1)
  ln(280, 474, 280, 502, lw: 1.0)
  ln(280, 488, 40, 488, lw: 0.9)
  txt(20, 488, $f$, px: 14, style: "italic")
  ln(300, 492, 300, 560, lw: 0.9)
  txt(318, 520, [PD], px: 16)
  // 地
  txt(26, 640, [GROUND], px: 18, style: "italic")
  ln(70, 632, 330, 632, lw: 0.9)
  ln(300, 560, 300, 632, lw: 0.9)
})
