// 图 5.25 芯片红外热成像（四个角部热点）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 860 / 773, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(773, 860, wcm: 12)
  bg()
  // 热成像底色（深蓝/青蓝）
  rect(30, 30, 720, 830, fill: rgb("#2b6fd0"), stroke: ink, lw: 0.8)
  // 中央较冷区域
  rect(30, 330, 720, 530, fill: rgb("#4a8fe0"), stroke: none)
  // 四角黄色/红色热斑（每个象限 5 个小块）
  for (qx, qy) in ((130, 100), (560, 100), (130, 690), (560, 690)) {
    rect(qx - 40, qy - 60, qx + 130, qy + 100, fill: rgb("#3b8be0"), stroke: none)
    for i in range(5) {
      rect(qx + i * 28, qy + 10, qx + 16 + i * 28, qy + 80, fill: rgb("#f2e21a"), stroke: none)
      rect(qx + i * 28 + 4, qy + 20, qx + 14 + i * 28, qy + 70, fill: rgb("#e03030"), stroke: none)
    }
  }
  // 中央两个小红点
  for (x, y) in ((330, 260), (470, 560)) {
    ell(x, y, 18, 10, fill: red, stroke: none)
  }
  // 色标
  let cols = (rgb("#2b6fd0"), rgb("#4a9fe8"), rgb("#8fd0b0"), rgb("#f2e21a"), rgb("#f48000"), rgb("#d02020"))
  for i in range(6) {
    rect(740, 30 + (5 - i) * 115, 766, 30 + (6 - i) * 115, fill: cols.at(i), stroke: ink, lw: 0.4)
  }
})
