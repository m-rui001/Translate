// 原图 p235_x796.jpeg：Viewbrics 学习目标填写页面
#set page(width: 13.6cm, height: 13.6 * 245 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6pt, fill: luma(50))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 245
#let u = 13.6 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2e8ec4")
#let green = rgb("#8bc34a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部导航栏
  draw.rect(P(0, 0), P(W, 31), fill: blue, stroke: none)
  draw.content(P(7, 15.5), text(size: 8pt, fill: white, "< 仪表盘"), anchor: "west")
  draw.content(P(340, 15.5), text(size: 9.4pt, fill: white, "分析：演讲"), anchor: "center")
  for i in range(0, 3) { draw.line(P(655, 9 + i * 5), P(672, 9 + i * 5), stroke: 1.4pt + white) }

  // 四步进度条
  draw.rect(P(83, 45), P(486, 62), fill: rgb("#f3f3f3"), stroke: none)
  draw.content(P(94, 53.5), text(size: 6pt, fill: rgb("#5b9bd5"), "1   自我评估"), anchor: "west")
  draw.content(P(224, 53.5), text(size: 6pt, fill: rgb("#5b9bd5"), "2   分析总结"), anchor: "west")
  draw.content(P(362, 53.5), text(size: 6pt, fill: rgb("#5b9bd5"), "3   阅读建议与优点"), anchor: "west")
  draw.line(P(478, 45), P(490, 53.5), P(478, 62), fill: rgb("#f3f3f3"), stroke: none)
  draw.line(P(490, 45), P(638, 45), P(638, 62), P(490, 62), close: true, fill: blue, stroke: none)
  draw.circle(P(500, 53.5), radius: 4.5 * u, fill: white, stroke: none)
  draw.content(P(500, 53.5), text(size: 5.4pt, fill: blue, "4"), anchor: "center")
  draw.content(P(508, 53.5), text(size: 5.4pt, fill: white, "制定学习目标"), anchor: "west")

  // 目标图标与标题
  draw.circle(P(91, 88), radius: 7 * u, fill: rgb("#e05a86"), stroke: none)
  draw.circle(P(91, 88), radius: 3.5 * u, fill: white, stroke: none)
  draw.line(P(93, 86), P(98, 81), stroke: 1.4pt + rgb("#e05a86"))
  draw.content(P(105, 88), text(size: 8.4pt, weight: "bold", fill: luma(40), "制定你最重要的学习目标"), anchor: "west")

  // 文本输入区
  draw.rect(P(84, 101), P(632, 161), fill: white, stroke: 0.8pt + luma(180))
  draw.content(P(91, 110), text(size: 7pt, fill: luma(60), "我会注意自己的声音，并让演讲结构更清晰。"), anchor: "west")
  // 右下角调整手柄
  draw.line(P(625, 157), P(631, 151), stroke: 0.6pt + luma(170))
  draw.line(P(621, 157), P(631, 147), stroke: 0.6pt + luma(170))

  // 底部按钮
  draw.rect(P(83, 177), P(132, 197), fill: green, stroke: none)
  draw.content(P(107, 187), text(size: 6.4pt, weight: "bold", fill: white, "上一步"), anchor: "center")
  draw.rect(P(577, 177), P(632, 197), fill: green, stroke: none)
  draw.content(P(604, 187), text(size: 6.4pt, weight: "bold", fill: white, "保存"), anchor: "center")
})
