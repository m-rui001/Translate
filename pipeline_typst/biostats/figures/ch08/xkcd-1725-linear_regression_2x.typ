// xkcd 1725：线性回归与星座（手写 CeTZ 重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14cm, height: 9.1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 9pt)
#let u = 14.0 / 959
// 左图 36 个散点（按原图像素位置量取）；右图所有点 = 左图平移 486px
#let pts = ((88,54),(372,68),(77,84),(278,86),(406,88),(362,98),(298,100),(150,122),(287,142),(325,142),(366,144),(230,158),(310,166),(186,172),(67,182),(131,182),(401,186),(213,187),(286,216),(380,222),(169,225),(230,226),(284,250),(339,270),(76,286),(296,289),(260,300),(391,302),(172,312),(93,318),(138,330),(265,374),(367,382),(153,386),(72,395),(294,402))
// 右图“狗熊星座”连线（散点下标）
#let edges = ((1,4),(1,5),(4,5),(5,6),(6,3),(6,9),(5,9),(9,8),(9,10),(9,12),(12,21),(21,20),(20,15),(15,14),(21,17),(17,13),(13,11),(11,17),(21,28),(21,26),(28,30),(30,33),(26,28),(26,31))
#let red = rgb("#E8291C")
#context canvas({
  bg(u, 959, 624)
  draw.rect(P(u,4,4), P(u,474,452), fill: none, stroke: 2pt + black)
  draw.rect(P(u,482,4), P(u,955,452), fill: none, stroke: 2pt + black)
  for (x, y) in pts { dot(u, x, y, r: 5.2) }
  ln(u, 36, 232, 438, 210, stroke: 2pt + red)
  txt(u, 250, 438, [R#super[2]=0.06], size: 10pt, fill: red)
  for (x, y) in pts { dot(u, x + 486, y, r: 5.2) }
  for (a, b) in edges {
    let p1 = pts.at(a); let p2 = pts.at(b)
    ln(u, p1.at(0) + 486, p1.at(1), p2.at(0) + 486, p2.at(1), stroke: 2pt + red)
  }
  txt(u, 718, 438, [REXTHOR, THE DOG-BEARER], size: 10pt, fill: red)
  txt(u, 479, 493, [I DON'T TRUST LINEAR REGRESSIONS WHEN IT'S HARDER], size: 9.5pt)
  txt(u, 479, 528, [TO GUESS THE DIRECTION OF THE CORRELATION FROM THE], size: 9.5pt)
  txt(u, 479, 563, [SCATTER PLOT THAN TO FIND NEW CONSTELLATIONS ON IT.], size: 9.5pt)
})
