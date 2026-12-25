// 图 1.24 说明 CT 思想的简单网格例子
#set page(width: 12cm, height: 8.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 819
#let Hpx = 608
#let u = 12cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cP = rgb("#6a3d9a")
  let cR = rgb("#d62728")

  // 2×2 网格：左上与右下为黑色方块，其余为白色
  box-rect(160, 115, 190, 190, fill: ink, stroke-color: ink, thick: 1.0pt)
  box-rect(350, 115, 190, 190, fill: white, stroke-color: ink, thick: 1.0pt)
  box-rect(160, 305, 190, 190, fill: white, stroke-color: ink, thick: 1.0pt)
  box-rect(350, 305, 190, 190, fill: ink, stroke-color: ink, thick: 1.0pt)

  // 四束 X 射线（水平/竖直/两条对角线方向）
  arr(238, 0, 238, 535, color: cP, thick: 1.3pt)
  arr(438, 0, 438, 535, color: cP, thick: 1.3pt)
  arr(0, 190, 570, 190, color: cP, thick: 1.3pt)
  arr(0, 390, 570, 390, color: cP, thick: 1.3pt)
  arr(70, 45, 580, 525, color: cP, thick: 1.3pt)
  arr(45, 590, 580, 85, color: cP, thick: 1.3pt)

  // 右侧测量值与噪声标注
  lbl(650, 78, [$2 sqrt(2) +$ #text(fill: cR)[$0.2$]], size: 13pt, anchor: "west")
  lbl(665, 150, [$1 + 0.1$], size: 13pt, anchor: "west")
  lbl(650, 218, [$1 - 0.05$], size: 13pt, anchor: "west")
  lbl(650, 288, [$0 - 0.03$], size: 13pt, anchor: "west")
  arr(575, 222, 520, 224, color: ink, thick: 0.8pt, scale: 0.3)
  lbl(650, 252, [噪声], size: 12pt, anchor: "west")
})
