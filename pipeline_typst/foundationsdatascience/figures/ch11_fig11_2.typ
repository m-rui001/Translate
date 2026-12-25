// 图 11.2：两个合并树（merge tree）森林：顶点标签为数字，向上合并
#set page(width: 14cm, height: 9.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 938.0
#let PH = 655.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#let lab(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 17pt)[$#s$])

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左树 ----------
  // 顶点标签
  lab(65, 65, "3")
  lab(185, 65, "1")
  lab(295, 65, "4")
  lab(420, 65, "8")
  lab(65, 245, "2")
  lab(295, 245, "6")
  lab(65, 435, "4")
  lab(65, 610, "5")

  // 上行合并（从下往上画折线）
  draw.line(P(65, 215), P(65, 92), stroke: 1.4pt)
  draw.line(P(65, 215), P(185, 92), stroke: 1.4pt)
  draw.line(P(295, 215), P(295, 92), stroke: 1.4pt)
  draw.line(P(295, 215), P(420, 92), stroke: 1.4pt)
  draw.line(P(65, 405), P(65, 272), stroke: 1.4pt)
  draw.line(P(65, 405), P(295, 272), stroke: 1.4pt)
  draw.line(P(65, 580), P(65, 462), stroke: 1.4pt)
  draw.line(P(65, 580), P(350, 462), stroke: 1.4pt)

  // ---------- 右树 ----------
  lab(545, 60, "3")
  lab(660, 60, "5")
  lab(775, 60, "7")
  lab(890, 60, "9")
  lab(545, 235, "4")
  lab(775, 235, "8")
  lab(545, 425, "6")

  draw.line(P(545, 205), P(545, 88), stroke: 1.4pt)
  draw.line(P(545, 205), P(660, 88), stroke: 1.4pt)
  draw.line(P(775, 205), P(775, 88), stroke: 1.4pt)
  draw.line(P(775, 205), P(890, 88), stroke: 1.4pt)
  draw.line(P(545, 395), P(545, 262), stroke: 1.4pt)
  draw.line(P(545, 395), P(775, 262), stroke: 1.4pt)
})
