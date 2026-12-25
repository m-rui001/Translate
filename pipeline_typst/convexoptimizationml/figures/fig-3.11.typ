// 图 3.11 感知机中的输入层与输出层
#set page(width: 11.4cm, height: 9.52cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 757
#let Hpx = 632
#let u = 11.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cLayer = rgb("#bfe8f4")

  // 顶部红色说明
  lbl(240, 18, [输入层与输出层之间没有隐藏层], size: 12pt, fill: red)

  // 网络梯形
  poly(((105, 28), (660, 62), (660, 598), (105, 588)), fill: white, stroke-color: ink, thick: 2.4pt)

  // 输入层背景
  box-rect(128, 28, 92, 546, fill: cLayer, stroke-color: rgb("#4aa9c4"), thick: 1.2pt, radius: 10)
  // 输出层背景
  box-rect(418, 58, 236, 526, fill: cLayer, stroke-color: rgb("#4aa9c4"), thick: 1.2pt, radius: 10)
  lbl(172, 610, [输入层], size: 16pt)
  lbl(535, 614, [输出层], size: 16pt)

  // 输入节点
  let ys = (75, 170, 275, 365, 455, 535)
  let names = ([$x_1$], [$x_2$], none, none, none, [$x_n$])
  for (i, yy) in ys.enumerate() {
    circ(172, yy, 24, fill: white, stroke-color: ink, thick: 1.5pt)
    if names.at(i) != none { lbl(172, yy, names.at(i), size: 14pt) }
  }
  // 连线到求和节点
  for yy in ys { seg(196, yy, 438, 285, color: ink, thick: 1.0pt) }
  lbl(270, 130, [$w_1$], size: 14pt)
  lbl(300, 220, [$w_2$], size: 14pt)
  lbl(335, 420, [$w_n$], size: 14pt)

  // 输出层内部：求和 + 激活
  draw.circle(P(525, 285), radius: 112, fill: white, stroke: (paint: ink, thickness: 1.7pt))
  lbl(545, 200, [$w^T x$], size: 21pt)
  box-rect(442, 250, 52, 70, fill: white, stroke-color: ink, thick: 1.4pt)
  lbl(468, 285, [$+$], size: 18pt)
  arr(494, 285, 520, 285, color: ink, thick: 1.0pt, scale: 0.25)
  box-rect(522, 240, 104, 100, fill: white, stroke-color: ink, thick: 1.4pt)
  seg(545, 320, 585, 320, color: ink, thick: 1.6pt)
  seg(585, 320, 585, 262, color: ink, thick: 1.6pt)
  seg(585, 262, 608, 262, color: ink, thick: 1.6pt)
  lbl(545, 202, [激活], size: 12pt, anchor: "west")

  // 输出 \hat y
  arr(635, 285, 695, 285, color: ink, thick: 1.2pt, scale: 0.3)
  lbl(720, 285, [$hat(y)$], size: 19pt, anchor: "west")
})
