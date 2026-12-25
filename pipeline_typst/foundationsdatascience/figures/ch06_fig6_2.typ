// 图 6.2：把区间划分成 |S|+1 个子区间（每段长度 m/(|S|+1)）
#set page(width: 15cm, height: 4.38cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1103.0
#let PH = 322.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部大花括号与 |S|+1 subsets 标签
  draw.line(
    P(20, 75), P(45, 50), P(500, 50), P(520, 35), P(540, 50),
    P(1050, 50), P(1075, 75), stroke: 3.0pt,
  )
  draw.content(P(550, 20), anchor: "center", text(size: 26pt)[$|S| + 1$ 个子集])

  // 主水平轴
  draw.line(P(15, 195), P(1085, 195), stroke: 1.5pt)

  // 分隔刻度（不等距，对应原图）
  for x in (150, 275, 325, 445, 620, 825, 860, 980) {
    draw.line(P(x, 155), P(x, 235), stroke: 1.2pt)
  }

  // 第一段下方的长度标注
  draw.content(P(140, 270), anchor: "center", text(size: 22pt)[$frac(m, |S| + 1)$])
})
