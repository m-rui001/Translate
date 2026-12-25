// 图 3.45 刑事再犯预测器（忽略敏感属性 z）
#set page(width: 12.4cm, height: 5.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 873
#let Hpx = 387
#let u = 12.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 目标函数输入
  lbl(90, 85, [目标], size: 14pt)
  lbl(102, 120, [$(x_1, x_2) = x$], size: 14pt)
  arr(222, 130, 295, 130, color: ink, thick: 1.2pt, scale: 0.24)

  // 预测器梯形
  poly(((300, 8), (835, 48), (835, 285), (300, 320)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(520, 135, [刑事再犯], size: 18pt)
  lbl(520, 195, [预测器], size: 18pt)

  // 输出
  arr(835, 130, 843, 130, color: ink, thick: 1.2pt, scale: 0.20)
  lbl(846, 130, [$hat(y)$], size: 12pt, anchor: "west")

  // 敏感属性 z 被划掉
  lbl(210, 190, [$z$], size: 17pt)
  arr(238, 185, 298, 185, color: ink, thick: 1.1pt, scale: 0.26)
  seg(263, 172, 288, 200, color: red, thick: 2.6pt)
  seg(288, 172, 263, 200, color: red, thick: 2.6pt)
  lbl(140, 240, [敏感], size: 14pt, fill: red)

  // 训练数据
  draw.line(P(600, 305), P(600, 250), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(600, 340, [${(x^((i)), z^((i)), y^((i)))}_(i=1)^m$], size: 16pt)
})
