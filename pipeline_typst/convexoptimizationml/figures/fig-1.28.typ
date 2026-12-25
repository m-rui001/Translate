// 图 1.28 二维物体离散矩阵的向量化
#set page(width: 12.6cm, height: 13.32cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 781
#let Hpx = 826
#let u = 12.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 左侧 50×50 离散矩阵（画成 5×5 个大格）
  let X0 = 90
  let Y0 = 178
  let cw = 82
  let ch = 80
  // 外框与 5×5 分格
  for i in range(0, 6) {
    seg(X0 + i * cw, Y0, X0 + i * cw, Y0 + 5 * ch, color: ink, thick: 1.2pt)
  }
  for j in range(0, 6) {
    seg(X0, Y0 + j * ch, X0 + 5 * cw, Y0 + j * ch, color: ink, thick: 1.2pt)
  }
  // 中间格内部的省略号分隔
  seg(X0, Y0 + 350, X0 + 5 * cw, Y0 + 350, color: ink, thick: 1.2pt)
  seg(X0, Y0 + 268, X0 + 5 * cw, Y0 + 268, color: ink, thick: 1.2pt)

  // 左上角 d2451, d2452
  lbl(103, 197, [$d_2451$], size: 12pt, anchor: "west")
  lbl(167, 197, [$d_2452$], size: 12pt, anchor: "west")
  lbl(300, 197, [$dots.c$], size: 14pt)
  lbl(453, 197, [$d_2500$], size: 12pt, anchor: "west")

  // 行省略号
  lbl(128, 342, [$dots.v$], size: 14pt)
  lbl(303, 342, [$dots.down$], size: 14pt)
  lbl(465, 342, [$dots.v$], size: 14pt)

  // 底部两行
  lbl(105, 490, [$d_51$], size: 12pt, anchor: "west")
  lbl(168, 490, [$d_52$], size: 12pt, anchor: "west")
  lbl(300, 490, [$dots.c$], size: 14pt)
  lbl(410, 490, [$d_99$], size: 12pt, anchor: "west")
  lbl(452, 490, [$d_100$], size: 12pt, anchor: "west")
  lbl(105, 560, [$d_1$], size: 12pt, anchor: "west")
  lbl(168, 560, [$d_2$], size: 12pt, anchor: "west")
  lbl(300, 560, [$dots.c$], size: 14pt)
  lbl(410, 560, [$d_49$], size: 12pt, anchor: "west")
  lbl(452, 560, [$d_50$], size: 12pt, anchor: "west")

  // 维度标注箭头
  arr(58, 600, 510, 600, color: ink, thick: 1.0pt, scale: 0.28)
  lbl(255, 625, [$n_1 = 50$], size: 14pt)
  arr(48, 190, 48, 590, color: ink, thick: 1.0pt, scale: 0.28)
  lbl(22, 380, [$n_2 = 50$], size: 14pt, rot: -90deg)

  // 向量化箭头
  arr(565, 365, 670, 365, color: ink, thick: 1.2pt, scale: 0.32)
  lbl(615, 330, [向量化], size: 13pt)

  // 右侧列向量 d（带分段的竖直条）
  let vx0 = 705
  let vx1 = 775
  draw.rect(P(vx0, 15), P(vx1, 810), fill: rgb("#f2f2f2"), stroke: (paint: ink, thickness: 1.3pt))
  for yy in (90, 160, 230, 300, 370, 440, 510, 580, 650, 715, 770) {
    seg(vx0, yy, vx1, yy, color: ink, thick: 1.1pt)
  }
  lbl(740, 48, [$d_1$], size: 11pt)
  lbl(740, 122, [$d_2$], size: 11pt)
  lbl(740, 195, [$dots.v$], size: 11pt)
  lbl(740, 265, [$d_50$], size: 11pt)
  lbl(740, 335, [$d_51$], size: 11pt)
  lbl(740, 405, [$d_52$], size: 11pt)
  lbl(740, 475, [$dots.v$], size: 11pt)
  lbl(740, 545, [$d_100$], size: 11pt)
  lbl(740, 615, [$dots.v$], size: 11pt)
  lbl(740, 683, [$d_2451$], size: 10pt)
  lbl(740, 742, [$d_2452$], size: 10pt)
  lbl(740, 795, [$dots.v$], size: 11pt)
})
