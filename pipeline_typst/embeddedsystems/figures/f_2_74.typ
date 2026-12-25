// 图 2.74 表达能力/简洁性-实现效率的三维对比（KPN、SDF、HSDF）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 313 / 635, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(635, 313, wcm: 14)
  bg()
  let g = rgb("#888888")
  // 三角坐标轴
  pl(((190, 250), (300, 40), (410, 250), (190, 250)), stroke: g, lw: 0.9)
  arr(200, 235, 290, 52, col: g, lw: 0.9, scale: 0.3)
  arr(390, 52, 420, 240, col: g, lw: 0.9, scale: 0.3)
  arr(200, 250, 430, 250, col: g, lw: 0.9, scale: 0.3)
  // 网格虚线
  for k in range(1, 5) {
    let y = 250 - k * 42
    let w = 105 - k * 22
    ln(300 - w, y, 300 + w, y, stroke: rgb("#dddddd"), lw: 0.5, dash: (2pt, 2pt))
  }
  txt(300, 22, [Expressiveness and succinctness], px: 22)
  txt(465, 246, [Implementation efficiency], px: 22, anchor: "west")
  // 图例
  circ(500, 74, 5, fill: white, stroke: purple, lw: 1.0)
  txt(516, 74, [Kahn process networks], px: 19, anchor: "west")
  circ(500, 106, 5, fill: red, stroke: red, lw: 1.0)
  txt(516, 106, [SDF], px: 19, anchor: "west")
  pl(((495, 132), (505, 142)), stroke: blue, lw: 1.6)
  pl(((495, 142), (505, 132)), stroke: blue, lw: 1.6)
  txt(516, 138, [Homogeneous SDF (HSDF)], px: 19, anchor: "west")
  // 数据点
  circ(300, 112, 5, fill: white, stroke: purple, lw: 1.0)
  circ(280, 86, 5, fill: white, stroke: purple, lw: 1.0)
  circ(275, 185, 5, fill: red, stroke: red, lw: 1.0)
  circ(260, 210, 5, fill: red, stroke: red, lw: 1.0)
  pl(((278, 205), (286, 213)), stroke: blue, lw: 1.6)
  pl(((278, 213), (286, 205)), stroke: blue, lw: 1.6)
  pl(((338, 200), (346, 208)), stroke: blue, lw: 1.6)
  pl(((338, 208), (346, 200)), stroke: blue, lw: 1.6)
  pl(((345, 118), (353, 126)), stroke: blue, lw: 1.6)
  pl(((345, 126), (353, 118)), stroke: blue, lw: 1.6)
})
