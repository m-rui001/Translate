// 图 3.33 判别器 D(·)：使 D(y) 尽可能大、D(ŷ) 尽可能小
#set page(width: 12cm, height: 5.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 791
#let Hpx = 351
#let u = 12cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 判别器梯形
  poly(((235, 5), (550, 5), (550, 280), (235, 320)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(390, 130, [判别器], size: 19pt)
  lbl(390, 195, [$D(dot)$], size: 20pt)

  // 真实数据 y
  lbl(55, 35, [真实], size: 16pt, fill: red)
  lbl(115, 35, [数据], size: 16pt)
  lbl(185, 35, [$y$], size: 18pt)
  arr(120, 75, 250, 125, color: ink, thick: 1.2pt, scale: 0.28)

  // 伪造数据 \hat y
  lbl(70, 270, [伪造], size: 16pt, fill: red)
  lbl(130, 270, [数据], size: 16pt)
  lbl(185, 315, [$hat(y)$], size: 18pt)
  arr(170, 285, 245, 225, color: ink, thick: 1.2pt, scale: 0.28)

  // 输出：判别结果
  arr(550, 150, 625, 150, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(660, 105, [$D(y)$], size: 18pt)
  lbl(660, 215, [$D(hat(y))$], size: 18pt)
  draw.line(P(760, 170), P(760, 110), stroke: (paint: rgb("#3b4fa0"), thickness: 3.0pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#3b4fa0")))
  draw.line(P(760, 225), P(760, 285), stroke: (paint: rgb("#d62728"), thickness: 3.0pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#d62728")))
})
