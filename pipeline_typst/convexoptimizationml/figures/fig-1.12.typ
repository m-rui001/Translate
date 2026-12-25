// 图 1.12 蒙日运输问题中的一种特定耦合
#set page(width: 14cm, height: 7.83cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1035
#let Hpx = 579
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 左侧运出土壤节点 x1..x3（黑色方块）
  let sq(cx, cy, name) = {
    box-rect(cx - 24, cy - 24, 48, 48, fill: ink, stroke-color: ink, thick: 0.5pt)
    lbl(cx, cy, name, size: 10pt, fill: white)
  }
  sq(95, 180, [$x_1$])
  sq(375, 465, [$x_2$])
  sq(850, 135, [$x_3$])

  // 右侧需求节点 y1..y4（白底圆圈）
  let oc(cx, cy, name) = {
    circ(cx, cy, 38, fill: white, stroke-color: ink, thick: 1.4pt)
    lbl(cx, cy, name, size: 10pt, fill: ink)
  }
  oc(410, 65, [$y_1$])
  oc(42, 490, [$y_2$])
  oc(650, 295, [$y_3$])
  oc(775, 450, [$y_4$])

  // 土壤运输方向箭头
  arr(118, 164, 388, 98, color: blue, thick: 1.4pt)
  arr(350, 470, 84, 480, color: blue, thick: 1.4pt)
  arr(395, 435, 620, 320, color: blue, thick: 1.4pt)
  arr(825, 165, 685, 267, color: blue, thick: 1.4pt)
  arr(835, 175, 795, 410, color: blue, thick: 1.4pt)

  // 运输概率标注
  lbl(200, 180, [$P_(X Y)(x_1, y_1) = s_1$], size: 12pt, anchor: "west")
  lbl(190, 462, [$P_(X Y)(x_2, y_2) = 0.5 s_2$], size: 12pt, anchor: "west")
  lbl(462, 330, [$P_(X Y)(x_2, y_3) = 0.5 s_2$], size: 12pt, anchor: "west")
  lbl(468, 252, [$P_(X Y)(x_3, y_3) = 0.8 s_3$], size: 12pt, anchor: "west")
  lbl(462, 405, [$P_(X Y)(x_3, y_4) = 0.2 s_3$], size: 12pt, anchor: "west")

  // 图例文字
  lbl(160, 528, [运出的土壤量], size: 10pt, anchor: "west")
  lbl(160, 560, [$s_1$: 土壤量,　$d_1$: 所需土壤量], size: 10pt, anchor: "west")
})
