// 图 2.50 图变换：三输入圆节点经 f_j 输出到两个节点
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 167 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 167, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  // 左侧三带点圆
  let dots3(x, y, r: 16) = {
    circ(x, y, r, fill: white, stroke: c, lw: 0.8)
    for d in ((-5, 0), (0, -6), (0, 6)) {
      circ(x + d.at(0), y + d.at(1), 3, fill: c, stroke: none)
    }
  }
  dots3(40, 36)
  dots3(40, 84)
  dots3(40, 132)
  // 中间方框 f_j
  rect(130, 56, 200, 104, fill: white, stroke: c, lw: 0.8)
  txt(165, 80, $f_j$, px: 22)
  arr(60, 38, 128, 72, col: c, lw: 0.8, scale: 0.3)
  arr(60, 84, 128, 84, col: c, lw: 0.8, scale: 0.3)
  arr(60, 128, 128, 96, col: c, lw: 0.8, scale: 0.3)
  txt(98, 40, [1], px: 16)
  txt(96, 66, [3], px: 16)
  txt(98, 126, [2], px: 16)
  // 输出两圆
  circ(360, 46, 16, fill: white, stroke: c, lw: 0.8)
  circ(360, 128, 16, fill: white, stroke: c, lw: 0.8)
  arr(202, 70, 342, 50, col: c, lw: 0.8, scale: 0.3)
  arr(202, 96, 342, 120, col: c, lw: 0.8, scale: 0.3)
  txt(280, 46, [1], px: 16)
  txt(270, 108, [2], px: 16)

  // 中间大箭头
  arr(400, 84, 520, 84, lw: 0.9, scale: 0.4)

  // 右侧：同构但权重为 1,3,2 与 1
  dots3(560, 36)
  dots3(560, 84)
  dots3(560, 132)
  rect(650, 56, 720, 104, fill: white, stroke: c, lw: 0.8)
  txt(685, 80, $f_j$, px: 22)
  arr(580, 38, 648, 72, col: c, lw: 0.8, scale: 0.3)
  arr(580, 84, 648, 84, col: c, lw: 0.8, scale: 0.3)
  arr(580, 128, 648, 96, col: c, lw: 0.8, scale: 0.3)
  txt(614, 40, [1], px: 16)
  txt(610, 66, [3], px: 16)
  txt(612, 126, [2], px: 16)
  circ(880, 46, 16, fill: white, stroke: c, lw: 0.8)
  circ(880, 128, 16, fill: white, stroke: c, lw: 0.8)
  arr(722, 70, 862, 50, col: c, lw: 0.8, scale: 0.3)
  arr(722, 96, 862, 120, col: c, lw: 0.8, scale: 0.3)
  txt(800, 46, [1], px: 16)
  txt(790, 108, [1], px: 16)
})
