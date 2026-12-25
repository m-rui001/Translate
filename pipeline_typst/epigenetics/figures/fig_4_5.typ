// 图 4.5：雌猫神经元中观察到的失活 X 染色体（巴氏小体）
// 底图为染色猫神经元显微照片；下方中文图注标明性别、巴氏小体（箭头）与核仁。
#set page(width: 13cm, height: (13 * 700 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 700
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

#place(top + left, image("fig_4_5.png", width: 13cm, height: (13 * 566 / 1400) * 1cm))

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)

  // 底部标注区
  draw.rect(P(0, 566), P(W, H), fill: rgb("#f6f8fb"), stroke: none)
  draw.line(P(0, 566), P(W, 566), stroke: 0.8pt + rgb("#c5ccd6"))

  // 三分栏
  draw.line(P(468, 580), P(468, 694), stroke: 0.6pt + rgb("#cfd5de"))
  draw.line(P(932, 580), P(932, 694), stroke: 0.6pt + rgb("#cfd5de"))

  // 左：雌性
  draw.content(P(220, 592), text(size: 9.6pt, weight: "bold", fill: ink)[雌性（♀）], anchor: "center")
  draw.content(P(220, 634), text(size: 8pt, fill: ink)[箭头：巴氏小体（失活 X 染色体）], anchor: "center")
  draw.content(P(220, 668), text(size: 8pt, fill: rgb("#444444"))[深色大圆：核仁], anchor: "center")

  // 中：雄性
  draw.content(P(700, 592), text(size: 9.6pt, weight: "bold", fill: ink)[雄性（♂）], anchor: "center")
  draw.content(P(700, 634), text(size: 8pt, fill: ink)[未见巴氏小体], anchor: "center")
  draw.content(P(700, 668), text(size: 8pt, fill: rgb("#444444"))[深色大圆：核仁], anchor: "center")

  // 右：雌性
  draw.content(P(1165, 592), text(size: 9.6pt, weight: "bold", fill: ink)[雌性（♀）], anchor: "center")
  draw.content(P(1165, 634), text(size: 8pt, fill: ink)[箭头：巴氏小体（失活 X 染色体）], anchor: "center")
  draw.content(P(1165, 668), text(size: 8pt, fill: rgb("#444444"))[深色大圆：核仁], anchor: "center")
})
