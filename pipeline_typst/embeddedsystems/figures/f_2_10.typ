// 图 2.10 带权有向图（节点 A–E 与 Z，用于标示等价关系）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 189 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 189, wcm: 14)
  bg()
  let nd = 30
  let pts = ((38, 80), (118, 55), (205, 55), (292, 55), (392, 55), (205, 140))
  let names = ("A", "B", "C", "D", "E", "Z")
  for i in range(6) {
    circ(pts.at(i).at(0), pts.at(i).at(1), nd, fill: white, lw: 0.9)
    txt(pts.at(i).at(0), pts.at(i).at(1), names.at(i), px: 20, style: "italic")
  }
  let e(i, j) = {
    let a = pts.at(i)
    let b = pts.at(j)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(0) + dx / d * nd, a.at(1) + dy / d * nd, b.at(0) - dx / d * nd, b.at(1) - dy / d * nd, lw: 0.8, scale: 0.35)
  }
  e(0, 1)
  e(0, 2)
  e(1, 2)
  e(2, 3)
  e(3, 4)
  txt(82, 36, [g], px: 18, style: "italic")
  txt(118, 26, [f], px: 18, style: "italic")
  txt(160, 32, [h], px: 18, style: "italic")
  txt(250, 34, [i], px: 18, style: "italic")
  txt(342, 34, [j], px: 18, style: "italic")
  arr(184, 120, 136, 72, lw: 0.8, scale: 0.35)
  arr(200, 112, 205, 85, lw: 0.8, scale: 0.35)
  arr(224, 120, 270, 76, lw: 0.8, scale: 0.35)
  arr(240, 132, 360, 82, lw: 0.8, scale: 0.35)
  txt(60, 138, [m], px: 18, style: "italic")
  txt(150, 118, [k], px: 18, style: "italic")
  txt(222, 104, [k], px: 18, style: "italic")
  txt(252, 118, [k], px: 18, style: "italic")
  txt(300, 128, [k], px: 18, style: "italic")
  pl(((205, 110), (48, 108)), lw: 0.8)
  arr(120, 107, 78, 108, lw: 0.8, scale: 0.35)
})
