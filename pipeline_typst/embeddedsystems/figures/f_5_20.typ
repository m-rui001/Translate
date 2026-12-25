// 图 5.20 功耗/温度矩阵热图（32×32 网格）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 840 / 852, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(852, 840, wcm: 12)
  bg()
  // 背景红黄区域
  rect(20, 20, 820, 820, fill: rgb("#f2c000"), stroke: ink, lw: 0.8)
  // 蓝色/青色块
  rect(20, 20, 260, 320, fill: rgb("#7b8fb5"), stroke: none)
  rect(20, 340, 340, 480, fill: rgb("#3b6fb0"), stroke: none)
  rect(20, 500, 120, 640, fill: rgb("#1f3fa0"), stroke: none)
  rect(120, 520, 400, 800, fill: rgb("#2b7fb5"), stroke: none)
  // 黄色/绿色过渡块
  for i in range(6) {
    rect(260 + i * 80, 20, 340 + i * 80, 220, fill: rgb("#e8e060"), stroke: none)
    rect(400 + i * 70, 280 + i * 40, 470 + i * 70, 360 + i * 40, fill: rgb("#d8e080"), stroke: none)
  }
  // 网格线
  for i in range(1, 16) {
    ln(20 + i * 50, 20, 20 + i * 50, 820, stroke: rgb("#00000033"), lw: 0.3)
    ln(20, 20 + i * 50, 820, 20 + i * 50, stroke: rgb("#00000033"), lw: 0.3)
  }
  // 红色对角线
  pl(((20, 20), (820, 820)), stroke: red, lw: 1.1)
  // 虚线分隔
  rect(220, 120, 620, 380, fill: none, stroke: ink, lw: 0.8, dash: (5pt, 3pt))
  rect(20, 420, 820, 780, fill: none, stroke: ink, lw: 0.8, dash: (5pt, 3pt))
  // 右侧色标
  let cols = (rgb("#1f3fa0"), rgb("#2b7fb5"), rgb("#7ad0a0"), rgb("#f2e21a"), rgb("#f48000"), rgb("#d83800"))
  for i in range(6) {
    rect(840, 20 + (5 - i) * 130, 862, 20 + (6 - i) * 130, fill: cols.at(i), stroke: ink, lw: 0.4)
  }
  txt(850, 60, [30], px: 13)
  txt(850, 200, [25], px: 13)
  txt(850, 340, [20], px: 13)
  txt(850, 480, [15], px: 13)
  txt(850, 620, [10], px: 13)
})
