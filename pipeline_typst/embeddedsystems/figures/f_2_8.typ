// 图 2.8 位置-时间轨迹（不同城市间移动）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 278 / 748, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(748, 278, wcm: 14)
  bg()
  // 坐标轴
  arr(40, 235, 730, 235, lw: 0.9)
  arr(40, 235, 40, 25, lw: 0.9)
  txt(720, 210, [t], px: 22, style: "italic")
  // 地点刻度
  let cities = ((100, "Cologne"), (230, "Aachen"), (360, "Amsterdam"), (490, "Brussels"), (610, "Paris"))
  for c in cities {
    ln(c.at(0), 228, c.at(0), 242, lw: 0.6)
    txt(c.at(0), 16, c.at(1), px: 16)
  }
  // 三条不同出发时刻的折线轨迹
  let tr1 = ((40, 215), (100, 120), (230, 120), (360, 85), (490, 160), (610, 70), (735, 70))
  let tr2 = ((40, 180), (100, 70), (230, 190), (360, 150), (490, 90), (610, 160), (735, 110))
  let tr3 = ((40, 150), (100, 190), (230, 60), (360, 200), (490, 120), (610, 200), (735, 150))
  pl(tr1, stroke: rgb("#1f77b4"), lw: 0.9, dash: (4pt, 2pt))
  pl(tr2, stroke: rgb("#2ca02c"), lw: 0.9)
  pl(tr3, stroke: rgb("#d62728"), lw: 0.9, dash: (5pt, 2pt))
})
