// 图 6.12 八种配置的相对性能柱状图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 294 / 408, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(408, 294, wcm: 12)
  bg()
  // 坐标轴
  ln(40, 230, 380, 230, lw: 0.9)
  ln(40, 230, 40, 30, lw: 0.9)
  // 8 根柱子
  let heights = (1.0, 0.828, 0.780, 0.757, 0.743, 0.734, 0.728, 0.724)
  let labels = ("1", "0.828", "0.780", "0.757", "0.743", "0.734", "0.728", "0.724")
  for i in range(8) {
    let x = 55 + i * 41
    let h = heights.at(i) * 180
    rect(x, 230 - h, x + 30, 230, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
    txt(x + 15, 230 - h - 10, labels.at(i), px: 16, angle: 90deg)
    txt(x + 15, 250, str(i + 1), px: 17)
  }
})
