// 图 1.13 垃圾邮件与正常邮件两个数据集的可视化（二维关键词频率散点）
#set page(width: 14cm, height: 8.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1133
#let Hpx = 664
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let c-blue = rgb("#3b4fa0")
  let c-red = rgb("#e23b2e")

  // 坐标轴（虚线、带箭头）
  arr(398, 365, 815, 365, color: lgray, thick: 0.9pt, dash: "dashed")
  arr(398, 365, 398, 18, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(710, 328, [关键词 1 的频率], size: 12pt)
  lbl(420, 24, [关键词 2 的频率], size: 12pt, anchor: "west")

  // 分类超平面
  seg(165, 595, 620, 108, color: ink, thick: 1.6pt)
  lbl(600, 120, [$a^T x - b = 0$], size: 14pt, anchor: "west")

  // 蓝色样本（垃圾邮件，y=1）
  let blue-pts = (
    (309, 52), (303, 91), (102, 91), (170, 96), (389, 101), (226, 124), (257, 131),
    (288, 150), (160, 154), (354, 157), (429, 162), (210, 174), (89, 183), (287, 199),
    (377, 217), (221, 227), (153, 232), (317, 238), (76, 263), (256, 270), (307, 304),
    (155, 305), (227, 308), (173, 373), (255, 428), (162, 458),
  )
  for p in blue-pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 7.5, fill: c-blue, stroke: none)
  }
  lbl(155, 48, [$y^((i)) = 1$], size: 14pt, fill: c-blue)

  // 红色样本（正常邮件，y=-1）
  let red-pts = (
    (631, 273), (626, 312), (493, 318), (711, 323), (548, 345), (611, 372), (482, 375),
    (677, 378), (751, 384), (572, 395), (412, 405), (610, 421), (477, 423), (699, 439),
    (543, 449), (475, 453), (640, 459), (399, 485), (579, 491), (478, 526), (630, 526),
    (550, 530), (600, 587), (413, 594), (496, 595), (578, 649),
  )
  for p in red-pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 7.5, fill: c-red, stroke: none)
  }
  lbl(845, 588, [$y^((j)) = -1$], size: 14pt, fill: c-red)
})
