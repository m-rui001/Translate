// 图 3.12 隐藏层中神经元的运算与感知机相同
#set page(width: 12.8cm, height: 9.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 845
#let Hpx = 638
#let u = 12.8cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cLayer = rgb("#bfe8f4")

  // 梯形网络
  poly(((90, 10), (785, 55), (785, 590), (90, 610)), fill: white, stroke-color: ink, thick: 2.4pt)
  // 输入层与输出层背景
  box-rect(130, 15, 85, 580, fill: cLayer, stroke-color: rgb("#4aa9c4"), thick: 1.2pt, radius: 8)
  lbl(172, 628, [输入层], size: 15pt)
  lbl(430, 628, [隐藏层], size: 15pt)
  lbl(710, 628, [输出层], size: 15pt)

  // 输入节点
  let ys = (90, 165, 265, 360, 455, 520)
  let names = ([$x_1$], [$x_2$], none, none, none, [$x_n$])
  for (i, yy) in ys.enumerate() {
    circ(172, yy, 24, fill: white, stroke-color: ink, thick: 1.5pt)
    if names.at(i) != none { lbl(172, yy, names.at(i), size: 14pt) }
  }

  // 隐藏层神经元大圆
  draw.circle(P(430, 145), radius: 72, fill: white, stroke: (paint: ink, thickness: 1.6pt))
  for yy in ys { seg(196, yy, 405, 145, color: ink, thick: 1.0pt) }
  // 求和+激活小框
  box-rect(398, 118, 48, 54, fill: white, stroke-color: ink, thick: 1.3pt)
  lbl(422, 145, [$+$], size: 16pt)
  arr(446, 145, 466, 145, color: ink, thick: 0.9pt, scale: 0.22)
  box-rect(468, 105, 66, 80, fill: white, stroke-color: ink, thick: 1.3pt)
  seg(480, 165, 502, 165, color: ink, thick: 1.4pt)
  seg(502, 165, 502, 125, color: ink, thick: 1.4pt)
  seg(502, 125, 520, 125, color: ink, thick: 1.4pt)
  lbl(392, 78, [$z_1^((1))$], size: 14pt)
  lbl(545, 80, [$a_1^((1))$], size: 14pt)
  lbl(360, 245, [$a_1^((1)) := sigma^((1))(z_1^((1)))$], size: 16pt)

  // 输出箭头与 \hat y
  arr(570, 145, 760, 145, color: ink, thick: 1.2pt, scale: 0.3)
  lbl(775, 145, [$hat(y)$], size: 19pt, anchor: "west")
})
