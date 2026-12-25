// 图 3.15 进化过程与复杂系统过程的类比
#set page(width: 14cm, height: 8.98cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1033
#let Hpx = 663
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 网络梯形
  poly(((90, 8), (775, 50), (775, 590), (90, 598)), fill: white, stroke-color: ink, thick: 2.4pt)

  // 各层灰色背景条
  draw.rect(P(135, 25), P(215, 585), fill: rgb("#e6e6e6"), stroke: none, radius: 12)
  draw.rect(P(385, 85), P(470, 540), fill: rgb("#e6e6e6"), stroke: none, radius: 12)
  draw.rect(P(685, 165), P(750, 435), fill: rgb("#e6e6e6"), stroke: none, radius: 12)

  // 输入节点
  let in-ys = (85, 160, 255, 345, 440, 540)
  let in-names = ([$x_1$], [$x_2$], none, none, none, [$x_n$])
  for (i, yy) in in-ys.enumerate() {
    circ(172, yy, 24, fill: white, stroke-color: ink, thick: 1.5pt)
    if in-names.at(i) != none { lbl(172, yy, in-names.at(i), size: 14pt) }
  }
  // 隐藏节点
  let hd-ys = (135, 205, 295, 390, 485)
  let hd-names = ([$a_1^((1))$], [$a_2^((1))$], none, none, [$a_n^((1))$])
  for (i, yy) in hd-ys.enumerate() {
    circ(425, yy, 24, fill: white, stroke-color: ink, thick: 1.5pt)
    if hd-names.at(i) != none { lbl(425, yy, hd-names.at(i), size: 12pt) }
  }
  // 输出节点
  circ(715, 290, 28, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(715, 290, [$hat(y)$], size: 15pt)

  // 全连接线
  for y1 in in-ys {
    for y2 in hd-ys {
      seg(196, y1, 401, y2, color: ink, thick: 0.8pt)
    }
  }
  for y2 in hd-ys {
    seg(449, y2, 687, 290, color: ink, thick: 1.0pt)
  }
  lbl(28, 290, [$x$], size: 19pt)
  arr(45, 290, 130, 290, color: ink, thick: 1.1pt, scale: 0.28)

  // 红色说明与括号
  lbl(478, 130, [激活 = 选择], size: 16pt, fill: red, anchor: "west")
  // 红色下花括号（“一代”）
  draw.line(P(140, 565), P(300, 590), P(460, 520), stroke: (paint: red, thickness: 2.2pt))
  lbl(650, 510, [下一代], size: 16pt, fill: ink)
  lbl(300, 628, [一代], size: 16pt, fill: rgb("#3b2f8f"))
  // 输出
  arr(750, 290, 810, 290, color: ink, thick: 1.1pt, scale: 0.28)
  lbl(830, 285, [$hat(y)$], size: 18pt, fill: red)
  lbl(890, 285, [物种], size: 16pt, fill: rgb("#3b2f8f"), anchor: "west")
})
