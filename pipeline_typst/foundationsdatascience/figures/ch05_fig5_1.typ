// 图 5.1：特征映射 φ 将左图的样本变换为右图的可分表示
#set page(width: 15cm, height: 4.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1762.0
#let PH = 569.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图 ----------
  draw.line(P(30, 270), P(700, 270), stroke: 1.0pt)
  draw.line(P(370, 25), P(370, 540), stroke: 1.0pt)
  draw.content(P(700, 225), anchor: "center", text(size: 16pt)[$x$])
  draw.content(P(345, 25), anchor: "center", text(size: 16pt)[$y$])
  draw.circle(P(370, 285), radius: 152 * u, stroke: 1.2pt)

  // 圆内/圆上的空心点
  for p in ((328, 155), (400, 245), (450, 260), (290, 425), (345, 510)) {
    draw.circle(P(..p), radius: 8 * u, fill: white, stroke: 1.2pt)
  }
  // 圆外的实心点
  for p in ((128, 270), (530, 105), (595, 105), (270, 465), (315, 510)) {
    draw.circle(P(..p), radius: 10 * u, fill: black)
  }

  // 映射箭头 φ
  draw.line(P(790, 270), P(950, 270), P(950, 235), P(990, 270), P(950, 305), P(950, 270), stroke: 1.6pt)
  draw.content(P(900, 190), anchor: "center", text(size: 16pt)[$phi$])

  // ---------- 右图 ----------
  draw.line(P(1110, 270), P(1670, 270), stroke: 1.0pt)
  draw.line(P(1200, 200), P(1200, 490), stroke: 1.0pt)
  draw.line(P(1390, 200), P(1390, 490), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // 左侧：六个空心点
  for (cx, cy) in ((1240, 240), (1290, 240), (1340, 240), (1240, 305), (1290, 305), (1340, 305)) {
    draw.circle(P(cx, cy), radius: 9 * u, fill: white, stroke: 1.2pt)
  }
  // 右侧：灰色点
  for (cx, cy) in ((1470, 240), (1530, 255), (1575, 240), (1460, 300), (1500, 305), (1545, 295), (1620, 290)) {
    draw.circle(P(cx, cy), radius: 10 * u, fill: rgb("#999999"), stroke: 1.0pt)
  }
})
