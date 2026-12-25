// ch02_02：各评分项成绩分布（水平箱线图）
// 原图 726×361 px；每行箱体、须线、中位数与离群点均由原图像素量取。
#set page(width: 14cm, height: 14cm * 395 / 726, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, fill: rgb("#2b2b2b"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14cm / 726
#let P(x, y) = (x * u, -y * u)
#let col-box = rgb("#6cd3c6")
#let col-line = rgb("#343534")
#let col-dot = rgb("#9b9b9b")
// (标签, Q1, Q3, 下须, 上须, 中位数, (离群点 x, ...))
#let rows = (
  ("Grade.Theory", 292, 590, 288, 692, 490, (150,)),
  ("Grade.SNA_2", 644, 690, 593, 694, 667, (441, 542)),
  ("Grade.SNA_1", 594, 691, 588, 693, 641, (188,)),
  ("Grade.Review", 527, 675, 520, 692, 591, (188, 686)),
  ("Grade.Project", 480, 657, 470, 692, 574, (188,)),
  ("Grade.Literature", 527, 675, 520, 692, 625, (222, 238)),
  ("Grade.Introduction", 493, 691, 485, 693, 591, ()),
  ("Grade.Group_self", 644, 690, 640, 694, 667, (188, 238, 289, 340, 390, 491, 542)),
  ("Grade.Group_All", 622, 650, 618, 675, 643, (188, 238, 289, 339)),
  ("Grade.Excercises", 690, 694, 686, 696, 691, ()),
  ("Grade.Ethics", 392, 691, 388, 693, 490, (150,)),
  ("Grade.Data", 341, 439, 239, 441, 389, (150,)),
  ("Grade.Critique", 392, 691, 388, 693, 490, (188,)),
  ("Final_grade", 476, 641, 322, 692, 589, (135, 150, 188)),
)
#context canvas({
  draw.rect(P(0, 0), P(726, 395), fill: white, stroke: none)
  for (x, lab) in ((170, "0.0"), (302, "2.5"), (433, "5.0"), (565, "7.5"), (697, "10.0")) {
    draw.line(P(x, 8), P(x, 330), stroke: 0.45pt + rgb("#ebebeb"))
    draw.content(P(x, 340), anchor: "north", text(size: 8pt, lab))
  }
  draw.line(P(160, 330), P(705, 330), stroke: 0.7pt + luma(80))
  draw.content(P(6, 175), anchor: "center", rotate(-90deg, text(size: 9pt, "动作")))
  draw.content(P(420, 386), anchor: "south", text(size: 9pt, "成绩分布"))
  for (i, d) in rows.enumerate() {
    let (lab, q1, q3, lo, hi, med, outs) = d
    let yc = 19.0 + i * 21.0
    draw.content(P(150, yc), anchor: "east", text(size: 8pt, lab))
    draw.line(P(lo, yc), P(q1, yc), stroke: 0.9pt + col-line)
    draw.line(P(q3, yc), P(hi, yc), stroke: 0.9pt + col-line)
    draw.rect(P(q1, yc - 7), P(q3, yc + 7), fill: col-box, stroke: 0.9pt + col-line)
    draw.line(P(med, yc - 7), P(med, yc + 7), stroke: 1.3pt + col-line)
    for ox in outs { draw.circle(P(ox, yc), radius: 2.8 * u, fill: col-dot, stroke: none) }
  }
})
