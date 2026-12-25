// ch05_p2：正态 Q–Q 图（残差样本分位数对理论分位数）
// 原图 727×541 px；空心圆点坐标由原图像素量取，参考线过 (−3.5,−4.4) 与 (2.7,3.6)。
#set page(width: 13cm, height: 13cm * 541 / 727, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: rgb("#111111"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13cm / 727
#let P(x, y) = (x * u, -y * u)
#let pts = ((679,112), (675,114), (707,115), (671,116), (701,119), (667,119), (712,120), (663,122), (660,124), (706,125), (655,126), (677,127), (652,128), (684,132), (648,131), (674,132), (666,132), (660,138), (670,138), (646,140), (666,143), (627,150), (620,148), (616,151), (612,154), (415,277), (411,280), (407,282), (403,284), (399,287), (421,289), (395,290), (392,292), (416,300), (387,294), (384,296), (380,299), (408,303), (376,302), (413,303), (372,304), (414,309), (368,306), (364,309), (408,311), (360,312), (356,314), (352,316), (348,319), (344,322), (406,322), (340,324), (410,327), (336,326), (332,329), (328,332), (388,335), (325,334), (380,336), (381,340), (385,342), (364,407), (335,408), (370,411), (380,410), (358,413), (329,414), (339,413), (375,415), (334,418))
#context canvas({
  draw.rect(P(0, 0), P(727, 541), fill: white, stroke: none)
  // 标题与图框
  draw.content(P(500, 50), anchor: "center", text(size: 15pt, weight: "bold", "Normal Q–Q Plot"))
  draw.rect(P(320, 105), P(718, 419), fill: none, stroke: 1.0pt + black)
  // 参考线
  draw.line(P(320, 331), P(718, 105), stroke: 0.9pt + black)
  // 坐标刻度（理论分位数 −2..2；样本分位数 −6..2）
  for (x, lab) in ((372, "-2"), (429, "-1"), (485, "0"), (541, "1"), (597, "2")) {
    draw.line(P(x, 419), P(x, 407), stroke: 0.9pt + black)
    draw.content(P(x, 435), anchor: "north", text(size: 12pt, lab))
  }
  for (y, lab) in ((163, "2"), (216, "0"), (270, "-2"), (324, "-4"), (377, "-6")) {
    draw.line(P(320, y), P(333, y), stroke: 0.9pt + black)
    draw.content(P(308, y), anchor: "east", rotate(-90deg, text(size: 12pt, lab)))
  }
  draw.content(P(294, 262), anchor: "center", rotate(-90deg, text(size: 14pt, "Sample Quantiles")))
  draw.content(P(519, 500), anchor: "center", text(size: 14pt, "Theoretical Quantiles"))
  // 样本点
  for (x, y) in pts {
    draw.circle(P(x, y), radius: 4.2 * u, fill: none, stroke: 1.0pt + black)
  }
})
