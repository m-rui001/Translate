// 图 11.15 常用贴片/引线电容外观（矢量示意近似照片）
#import "./_kit.typ": *
#fig(685, 126, 13.0, u => {
  let g1 = rgb("#9a9a9a")
  let g2 = rgb("#c4c4c4")
  let dark = rgb("#3a3a3a")
  // 左侧三颗小陶瓷电容（棕褐色）
  let cap(x, y, w, h, col) = {
    rect(u, x, y, x + w, y + h, fill: col, stroke: 0.5pt + dgray)
    rect(u, x, y, x + w * 0.22, y + h, fill: rgb("#d8d0c0"), stroke: 0.4pt + dgray)
    rect(u, x + w * 0.78, y, x + w, y + h, fill: rgb("#d8d0c0"), stroke: 0.4pt + dgray)
  }
  cap(84, 40, 22, 15, rgb("#8a6a4a"))
  cap(110, 44, 22, 15, rgb("#a07a52"))
  cap(96, 60, 22, 15, rgb("#8a6a4a"))
  cap(132, 62, 22, 15, rgb("#7a5a3a"))
  // 红色薄膜电容（带引线）
  for (x, y, rot) in ((176, 38, 18deg), (206, 58, -25deg)) {
    rect(u, x - 12, y - 6, x + 12, y + 6, fill: rgb("#a8322a"), stroke: 0.4pt + dgray)
    ln(u, (x - 16, y + 2), (x - 26, y + 10), stroke: 0.7pt + g1)
    ln(u, (x + 16, y + 2), (x + 26, y - 4), stroke: 0.7pt + g1)
  }
  // 中间四颗灰色贴片电容
  for (x, y, w, h) in ((270, 40, 48, 28), (330, 44, 48, 28), (380, 42, 44, 24), (286, 74, 44, 24), (340, 76, 42, 24)) {
    rect(u, x, y, x + w, y + h, fill: g2, stroke: 0.5pt + g1)
    rect(u, x, y, x + w * 0.18, y + h, fill: rgb("#e0e0e0"), stroke: 0.3pt + g1)
    rect(u, x + w * 0.82, y, x + w, y + h, fill: rgb("#e0e0e0"), stroke: 0.3pt + g1)
  }
  // 右侧黑色薄膜电容（带字）
  for (x, y, w, h) in ((430, 36, 42, 24), (470, 68, 42, 24), (500, 40, 44, 24)) {
    rect(u, x, y, x + w, y + h, fill: dark, stroke: 0.4pt + ink)
    txt(u, x + w / 2, y + h / 2, "C", size: 5pt, fill: rgb("#d0d0d0"))
  }
  // 最右侧黑色插座元件与蓝色电解电容
  rect(u, 548, 52, 576, 78, fill: dark, stroke: 0.4pt + ink)
  rect(u, 556, 46, 570, 60, fill: g2, stroke: 0.4pt + g1)
  // 蓝色圆柱电解电容
  circ(u, 610, 68, 15, fill: rgb("#2f5f9f"), stroke: 0.5pt + ink)
  circ(u, 610, 68, 11, fill: rgb("#c0392b"), stroke: 0.4pt + dgray)
  txt(u, 610, 68, "C", size: 5pt, fill: white)
  rect(u, 596, 80, 624, 88, fill: rgb("#5a5a5a"), stroke: 0.4pt + ink)
})
