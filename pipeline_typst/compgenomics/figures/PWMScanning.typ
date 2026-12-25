// PWM 位置权重矩阵扫描示意：A/C/G 三行权重、红框选中基序、评分计算 100(-3.6+)/(7.2+)=15.6。原图 1127×731。
#set page(width: 14cm, height: 9.079cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1127
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1127, 731), fill: rgb("#050505"), stroke: none)
  // 行标签 A C G
  let lab-x = 430
  draw.content(P(lab-x, 160), text(size: 12.0pt, weight: "bold", fill: rgb("#e82020"))[A], anchor: "center")
  draw.content(P(lab-x, 218), text(size: 12.0pt, weight: "bold", fill: rgb("#3060e8"))[C], anchor: "center")
  draw.content(P(lab-x, 276), text(size: 12.0pt, weight: "bold", fill: rgb("#20c040"))[G], anchor: "center")
  // 每列的小刻度（白色小竖框）
  for x in (520, 600, 680, 760, 840) {
    draw.rect(P(x - 5, 128), P(x + 5, 150), fill: none, stroke: 1.8pt + rgb("#d0d0d0"))
  }
  // 红框：列选择（每列选中的字母行）
  // 第1列 A、第2列 C、第3列 A、第4列 C、第5列 G
  let cw = 80
  let col-x = 520
  let rows = (0, 1, 0, 1, 2) // A,C,A,C,G
  let ys = (160, 218, 276)
  for (i, r) in rows.enumerate() {
    let cx = col-x + i * cw
    let cy = ys.at(r)
    draw.rect(P(cx - 32, cy - 22), P(cx + 32, cy + 22), fill: none, stroke: 3pt + rgb("#e82020"))
  }
  // 白色基线
  draw.line(P(460, 326), P(880, 326), stroke: 2.6pt + rgb("#c8c8c8"))
  // 红色得分（每列权重）
  let weights = ("-1.32", "0.68", "-1.32", "-1.32", "-0.32")
  for (i, w) in weights.enumerate() {
    draw.content(P(col-x + i * cw, 372), text(size: 11.3pt, weight: "bold", fill: rgb("#e82020"))[#w], anchor: "center")
  }
  // 求和 -3.6（红）与分母 7.2（绿）
  draw.content(P(580, 440), text(size: 12.0pt, weight: "bold", fill: rgb("#e82020"))[-3.6], anchor: "center")
  draw.content(P(580, 520), text(size: 12.0pt, weight: "bold", fill: rgb("#20d040"))[7.2], anchor: "center")
  // 结果公式
  draw.content(P(450, 650), text(size: 12.0pt, weight: "bold", fill: rgb("#20d040"))[100(], anchor: "center")
  draw.content(P(570, 650), text(size: 12.0pt, weight: "bold", fill: rgb("#e82020"))[-3.6+], anchor: "center")
  draw.content(P(700, 650), text(size: 12.0pt, weight: "bold", fill: rgb("#20d040"))[)/(7.2+], anchor: "center")
  draw.content(P(830, 650), text(size: 12.0pt, weight: "bold", fill: rgb("#20d040"))[)=15.6], anchor: "center")
})
