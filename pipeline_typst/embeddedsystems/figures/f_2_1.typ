// 图 2.1 带权有向图（节点 A–E 与 Z）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 189 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 189, wcm: 14)
  bg()
  let nd = 30   // 节点半径
  let pts = ((38, 80), (118, 55), (205, 55), (292, 55), (392, 55), (205, 140))
  let names = ("A", "B", "C", "D", "E", "Z")

  // 节点圆
  for i in range(6) {
    circ(pts.at(i).at(0), pts.at(i).at(1), nd, fill: white, lw: 0.9)
    txt(pts.at(i).at(0), pts.at(i).at(1), names.at(i), px: 20, style: "italic")
  }

  // 图边（带标号 g, h, i, j, k, m）
  let edge(i, j, lab, lx, ly, curved: false) = {
    let a = pts.at(i)
    let b = pts.at(j)
    if curved {
      pl(((a.at(0) + 12, a.at(1) + 18), (110, 150), (b.at(0), b.at(1) + nd + 2)), lw: 0.8)
    } else {
      let dx = b.at(0) - a.at(0)
      let dy = b.at(1) - a.at(1)
      let d = calc.sqrt(dx * dx + dy * dy)
      let ax = a.at(0) + dx / d * nd
      let ay = a.at(1) + dy / d * nd
      let bx = b.at(0) - dx / d * nd
      let by = b.at(1) - dy / d * nd
      arr(ax, ay, bx, by, lw: 0.8, scale: 0.35)
    }
    txt(lx, ly, lab, px: 18, style: "italic")
  }
  edge(0, 1, [g], 82, 36)
  edge(0, 2, [f], 118, 28)
  edge(1, 2, [h], 160, 32)
  edge(2, 3, [i], 250, 34)
  edge(3, 4, [j], 342, 34)
  // 从 Z 出发的边
  pl(((205, 110), (48, 108)), lw: 0.8)
  arr(120, 107, 78, 108, lw: 0.8, scale: 0.35)
  txt(60, 138, [m], px: 18, style: "italic")
  // Z -> B, C, D, E
  arr(184, 120, 136, 72, lw: 0.8, scale: 0.35)
  txt(150, 118, [k], px: 18, style: "italic")
  arr(200, 112, 205, 85, lw: 0.8, scale: 0.35)
  txt(222, 104, [k], px: 18, style: "italic")
  arr(224, 120, 270, 76, lw: 0.8, scale: 0.35)
  txt(252, 118, [k], px: 18, style: "italic")
  arr(240, 132, 360, 82, lw: 0.8, scale: 0.35)
  txt(300, 128, [k], px: 18, style: "italic")
})
