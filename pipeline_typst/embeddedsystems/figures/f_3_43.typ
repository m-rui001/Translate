// 图 3.43 性能随核心数/资源变化的曲线（棕色折线）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 426 / 643, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(643, 426, wcm: 12)
  bg()
  // 网格
  for y in range(2, 11) {
    ln(60, 40 + (10 - y) * 36, 590, 40 + (10 - y) * 36, stroke: rgb("#e0e0e0"), lw: 0.6)
    txt(40, 40 + (10 - y) * 36, str(y), px: 17)
  }
  // 纵轴与横轴
  ln(60, 30, 60, 350, lw: 0.9)
  ln(60, 350, 590, 350, lw: 0.9)
  // 棕色曲线
  let pts = ((70, 250), (86, 238), (102, 262), (118, 250), (134, 252), (150, 252), (166, 235), (200, 150), (230, 113), (260, 104), (290, 104), (330, 100), (360, 90), (400, 55), (460, 54), (520, 56), (570, 58))
  pl(pts, stroke: rgb("#8c4a00"), lw: 1.2)
  for p in pts { circ(p.at(0), p.at(1), 3.5, fill: rgb("#8c4a00"), stroke: none) }
})
