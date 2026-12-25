// ch02_08：SAWSES 调查各维度得分（水平箱线图）
// 原图 583×390 px；每行箱体、须线、中位数与离群点均由原图像素量取。
#set page(width: 14cm, height: 14cm * 390 / 583, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, fill: rgb("#2b2b2b"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14cm / 583
#let P(x, y) = (x * u, -y * u)
#let col-box = rgb("#6cd3c6")
#let col-line = rgb("#343534")
#let col-dot = rgb("#9b9b9b")
// (标签, Q1, Q3, 下须, 上须, 中位数, (离群点 x, ...))
#let rows = (
  ("overcoming difficulties", 445, 543, 440, 556, 491, (148, 183, 225, 244, 261, 271, 277, 283)),
  ("academic words", 445, 557, 440, 558, 505, (155, 162, 174, 183, 208, 214, 223, 251, 259, 265)),
  ("synthesis", 448, 557, 443, 558, 509, (159, 183, 227, 237, 255, 266)),
  ("creativity", 396, 529, 392, 558, 467, (144, 164, 182)),
  ("being understandable", 413, 529, 408, 558, 477, (155, 171, 213, 224, 231)),
  ("improvement from feedback", 455, 557, 450, 558, 516, (142, 148, 181, 210, 230)),
  ("reflectivity", 434, 557, 430, 558, 502, (150, 164, 182, 211, 220, 234)),
  ("spark", 365, 515, 362, 517, 446, (159, 179)),
  ("connecting ideas", 399, 532, 397, 535, 477, (183,)),
  ("overall", 417, 525, 412, 558, 484, (162, 174, 213, 243)),
  ("active voice", 389, 536, 384, 558, 467, (144, 148, 160, 178)),
  ("originality", 375, 508, 370, 558, 446, (144, 182)),
  ("discipline", 424, 538, 420, 558, 481, (140, 149)),
  ("recognising wandering away", 396, 524, 392, 558, 463, (150, 151, 161, 170, 176, 182)),
  ("adaptability to the assignment", 424, 532, 420, 558, 481, (144, 164, 171)),
  ("detecting unuseful feedback", 413, 539, 408, 558, 484, (142, 148, 181, 209)),
)
#context canvas({
  draw.rect(P(0, 0), P(583, 390), fill: white, stroke: none)
  for (x, lab) in ((190, "0"), (285, "25"), (380, "50"), (475, "75"), (570, "100")) {
    draw.line(P(x, 8), P(x, 352), stroke: 0.45pt + rgb("#ebebeb"))
    draw.content(P(x, 362), anchor: "north", text(size: 8pt, lab))
  }
  draw.line(P(180, 352), P(570, 352), stroke: 0.7pt + luma(80))
  draw.content(P(6, 185), anchor: "center", rotate(-90deg, text(size: 9pt, "Dimension")))
  draw.content(P(360, 383), anchor: "south", text(size: 9pt, "Survey results"))
  for (i, d) in rows.enumerate() {
    let (lab, q1, q3, lo, hi, med, outs) = d
    let yc = 19.0 + i * 20.7
    draw.content(P(160, yc), anchor: "east", text(size: 8pt, lab))
    draw.line(P(lo, yc), P(q1, yc), stroke: 0.9pt + col-line)
    draw.line(P(q3, yc), P(hi, yc), stroke: 0.9pt + col-line)
    draw.rect(P(q1, yc - 7), P(q3, yc + 7), fill: col-box, stroke: 0.9pt + col-line)
    draw.line(P(med, yc - 7), P(med, yc + 7), stroke: 1.3pt + col-line)
    for ox in outs { draw.circle(P(ox, yc), radius: 2.8 * u, fill: col-dot, stroke: none) }
  }
})
