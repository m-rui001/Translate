// 图 1.26 CT 的离散化思想：光束穿过的网格与加权求和
#set page(width: 15cm, height: 9.02cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1113
#let Hpx = 669
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cBlue = rgb("#2d9fd0")
  let cBeam = rgb("#4a4fb0")

  // 网格：x 55..770，y 95..610，步长 33.5（约 21×15 格）
  let x0 = 55
  let y0 = 95
  let step = 33.5
  // 先铺蓝色光束经过的方格
  let cells = ((0, 11), (1, 10), (2, 9), (3, 8), (4, 7), (5, 6), (6, 5), (7, 4), (8, 3), (9, 2), (10, 1), (11, 0))
  // 列/行偏移与原图中斜带一致
  let blue = ((89, 465), (122, 432), (155, 399), (189, 365), (222, 332), (255, 299), (289, 266), (322, 233), (355, 200), (389, 166), (422, 133), (455, 100))
  for (bx, by) in blue {
    draw.rect(P(bx, by), P(bx + step, by + step), fill: cBlue, stroke: (paint: ink, thickness: 0.6pt))
  }
  // 网格线
  for i in range(0, 22) {
    let xx = x0 + i * step
    draw.line(P(xx, y0), P(xx, 610), stroke: (paint: luma(60), thickness: 0.5pt))
  }
  for j in range(0, 16) {
    let yy = y0 + j * step
    draw.line(P(x0, yy), P(770, yy), stroke: (paint: luma(60), thickness: 0.5pt))
  }
  // 坐标轴箭头（左下角）
  arr(55, 610, 55, 40, color: lgray, thick: 0.8pt, dash: "dashed", scale: 0.28)
  arr(55, 610, 890, 610, color: lgray, thick: 0.8pt, dash: "dashed", scale: 0.28)

  // 光束斜线
  arr(100, 505, 685, 95, color: cBeam, thick: 2.0pt, scale: 0.36)

  // 光束经过的单元格标注
  lbl(340, 245, [$d_1 d_2 d_3 d_4 d_5$], size: 13pt)
  lbl(512, 215, [$d_i$], size: 13pt)
  arr(510, 240, 470, 260, color: ink, thick: 0.7pt, scale: 0.25)
  // 网格内穿越长度 a_ij
  lbl(468, 82, [$a_(i j)$], size: 13pt)
  arr(486, 95, 506, 165, color: ink, thick: 0.7pt, scale: 0.25)
  arr(457, 105, 474, 160, color: ink, thick: 0.7pt, scale: 0.25)

  // 顶部公式与说明
  lbl(8, 38, [光束穿过第 $i$ 个网格的长度], size: 12pt, anchor: "west")
  lbl(760, 30, [$b = integral d(p(t)) dif t + nu$], size: 13.5pt, anchor: "west")
  lbl(760, 118, [$approx$], size: 14pt, anchor: "west")
  lbl(840, 132, [$sum_(i in S_"beam") a_i d_i$], size: 14pt, anchor: "west")
  lbl(800, 210, [$i in S_"beam"$], size: 12pt, anchor: "west", fill: cBeam)
  arr(790, 270, 880, 232, color: ink, thick: 0.7pt, scale: 0.25)
  lbl(785, 290, [光束经过的网格索引集合], size: 11pt, anchor: "west")
})
