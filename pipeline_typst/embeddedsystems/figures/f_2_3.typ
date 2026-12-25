// 图 2.3 带源/汇节点的任务图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 225 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 225, wcm: 14)
  bg()
  let r = 18
  let n = ((156, 152), (250, 102), (250, 202), (342, 202), (420, 152))
  let lab = ($tau_1$, $tau_2$, $tau_3$, $tau_4$, $tau_5$)
  for i in range(5) {
    circ(n.at(i).at(0), n.at(i).at(1), r, fill: white, lw: 0.9)
    txt(n.at(i).at(0), n.at(i).at(1), lab.at(i), px: 18)
  }
  // 源点（左）与汇点（右）
  circ(88, 152, 7, fill: black, stroke: none)
  arr(95, 152, 138, 152, lw: 0.8, scale: 0.35)
  circ(482, 152, 7, fill: black, stroke: none)
  arr(438, 152, 475, 152, lw: 0.8, scale: 0.35)
  let e(i, j) = {
    let a = n.at(i)
    let b = n.at(j)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(0) + dx / d * r, a.at(1) + dy / d * r, b.at(0) - dx / d * r, b.at(1) - dy / d * r, lw: 0.8, scale: 0.35)
  }
  e(0, 1)
  e(0, 2)
  e(1, 4)
  e(2, 3)
  e(3, 4)
})
