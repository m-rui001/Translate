// =====================================================================
// 图 12.6 —— 60 层模式层及其 a_k、b_k 系数（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig12.6.png（881×664 px）
//
// 自上而下依次为模式顶（i=1）、模式层（model level，虚线，j）、
// 界面（interface，实线，i），底部为模式面（i=61=I）。
// 右侧列出对应的 a（Pa）与 b（Pa Pa⁻¹）系数；红字为数据行。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1150
#let H = 664
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
// 重新排布右侧三列（i / a / b）的横向位置，避免长标签与数值列相互重叠及右缘裁切
#let P(x, y) = (if x >= 1000 { x * u } else if x >= 700 { (x + 138) * u } else if x >= 600 { (x + 30) * u } else if x >= 500 { (x - 15) * u } else { x * u }, -y * u)
#let mono = ("Courier New", "Noto Sans SC")

#let c-ink = rgb("#1a1a1a")
#let c-red = rgb("#d62728")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表头
  draw.content(P(645, 22), text(font: mono, size: 9.4pt)[a (Pa)], anchor: "west")
  draw.content(P(772, 22), text(font: mono, size: 9.4pt)[b (Pa Pa#super[−1])], anchor: "west")

  draw.content(P(30, 57), text(font: mono, size: 9.4pt)[#text(weight: "bold")[================ 模型大气顶 ============]], anchor: "west")
  draw.content(P(505, 57), text(font: mono, size: 9.4pt)[i = 1], anchor: "west")
  draw.content(P(645, 57), text(font: mono, size: 9.4pt, fill: c-red)[a = 0.00000], anchor: "west")
  draw.content(P(772, 57), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.00000], anchor: "west")
  draw.content(P(30, 87), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j = 1], anchor: "west")
  draw.content(P(645, 87), text(font: mono, size: 9.4pt, fill: c-red)[a = 10.00000], anchor: "west")
  draw.content(P(772, 87), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.00000], anchor: "west")
  draw.content(P(30, 116), text(font: mono, size: 9.4pt)[================ 界面 ==============], anchor: "west")
  draw.content(P(505, 116), text(font: mono, size: 9.4pt)[i = 2], anchor: "west")
  draw.content(P(645, 116), text(font: mono, size: 9.4pt, fill: c-red)[a = 20.00000], anchor: "west")
  draw.content(P(772, 116), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.00000], anchor: "west")
  draw.content(P(30, 144), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j = 2], anchor: "west")
  draw.content(P(645, 144), text(font: mono, size: 9.4pt, fill: c-red)[a = 28.21708], anchor: "west")
  draw.content(P(772, 144), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.00000], anchor: "west")
  draw.content(P(30, 170), text(font: mono, size: 9.4pt)[================ 界面 ==============], anchor: "west")
  draw.content(P(505, 170), text(font: mono, size: 9.4pt)[i = 3], anchor: "west")
  draw.content(P(645, 170), text(font: mono, size: 9.4pt, fill: c-red)[a = 38.42530], anchor: "west")
  draw.content(P(772, 170), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.00000], anchor: "west")
  draw.content(P(30, 276), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j - 1], anchor: "west")
  draw.content(P(30, 304), text(font: mono, size: 9.4pt)[================ 界面 ==============], anchor: "west")
  draw.content(P(505, 304), text(font: mono, size: 9.4pt)[i - 1], anchor: "west")
  draw.content(P(30, 336), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j], anchor: "west")
  draw.content(P(30, 364), text(font: mono, size: 9.4pt)[================ 界面 ==============], anchor: "west")
  draw.content(P(505, 364), text(font: mono, size: 9.4pt)[i], anchor: "west")
  draw.content(P(30, 400), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j + 1], anchor: "west")
  draw.content(P(30, 497), text(font: mono, size: 9.4pt)[================ 界面 ==============], anchor: "west")
  draw.content(P(505, 497), text(font: mono, size: 9.4pt)[i = 59], anchor: "west")
  draw.content(P(645, 497), text(font: mono, size: 9.4pt, fill: c-red)[a = 7.36774], anchor: "west")
  draw.content(P(772, 497), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.99402], anchor: "west")
  draw.content(P(30, 525), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j = 59], anchor: "west")
  draw.content(P(645, 525), text(font: mono, size: 9.4pt, fill: c-red)[a = 3.68387], anchor: "west")
  draw.content(P(772, 525), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.99582], anchor: "west")
  draw.content(P(30, 553), text(font: mono, size: 9.4pt)[================ 界面 ==============], anchor: "west")
  draw.content(P(505, 553), text(font: mono, size: 9.4pt)[i = 60], anchor: "west")
  draw.content(P(645, 553), text(font: mono, size: 9.4pt, fill: c-red)[a = 0.00000], anchor: "west")
  draw.content(P(772, 553), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.99763], anchor: "west")
  draw.content(P(30, 583), text(font: mono, size: 9.4pt)[------------ #text(fill: c-red)[模式层] ------ #text(fill: c-red)[（数据）] ------- j = 60 = J], anchor: "west")
  draw.content(P(645, 583), text(font: mono, size: 9.4pt, fill: c-red)[a = 0.00000], anchor: "west")
  draw.content(P(772, 583), text(font: mono, size: 9.4pt, fill: c-red)[b = 0.99881], anchor: "west")
  draw.content(P(30, 610), text(font: mono, size: 9.4pt)[#text(weight: "bold")[================ 模式面 ================]], anchor: "west")
  draw.content(P(505, 610), text(font: mono, size: 9.4pt)[i = 61 = I], anchor: "west")
  draw.content(P(645, 610), text(font: mono, size: 9.4pt, fill: c-red)[a = 0.00000], anchor: "west")
  draw.content(P(772, 610), text(font: mono, size: 9.4pt, fill: c-red)[b = 1.00000], anchor: "west")
})
