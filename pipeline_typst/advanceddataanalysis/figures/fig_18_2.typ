// 图 18.2：时间序列链式图模型 ··· → X_{t−1} → X_t → X_{t+1} → ···
#set page(width: 12cm, height: (12 * 50 / 890) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 890
#let H = 50
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 省略号、节点与箭头按原图水平排列
  draw.content(P(35, 24), text(size: 11pt)[$dots.c$], anchor: "center")
  draw.content(P(145, 24), text(size: 10pt)[$X_(t-1)$], anchor: "center")
  draw.content(P(360, 24), text(size: 10pt)[$X_t$], anchor: "center")
  draw.content(P(585, 24), text(size: 10pt)[$X_(t+1)$], anchor: "center")
  draw.content(P(735, 24), text(size: 11pt)[$dots.c$], anchor: "center")
  draw.line(P(80, 25), P(112, 25), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(150, 25), P(332, 25), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(370, 25), P(552, 25), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(598, 25), P(705, 25), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.content(P(775, 24), text(size: 11pt)[$dots.c$], anchor: "center")
  draw.line(P(770, 25), P(800, 25), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.content(P(830, 24), text(size: 11pt)[$dots.c$], anchor: "center")
})
