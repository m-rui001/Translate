// 图 8.6 三组（DC 1、DC 2、DC 3-4）物种/类群重叠的 Venn 图
// 原图 905×847 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 905
#let PH = 847
#let W = 11.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let r = 380
  // 三个圆：上中（DC 1，白）、左下（DC 2，深灰）、右下（DC 3-4，深灰）
  let c1 = (452, 305)
  let c2 = (300, 545)
  let c3 = (620, 545)
  // 绘制顺序：白圆轮廓在最上；灰圆相互交集用中灰叠加示意
  // 先画两个深灰圆
  draw.circle(P(c2.at(0), c2.at(1)), radius: r * u, fill: rgb("#6B6B6B"), stroke: 1.4pt + rgb("#222222"))
  draw.circle(P(c3.at(0), c3.at(1)), radius: r * u, fill: rgb("#4A4A4A"), stroke: 1.4pt + rgb("#222222"))
  // 两灰圆交集（较深/中灰）
  draw.circle(P((c2.at(0) + c3.at(0)) / 2, 605), radius: 178 * u, fill: rgb("#808080"), stroke: none)
  // 白色上圆：填充白色但半透明近似不行——使用白色覆盖后再画内部交集阴影
  draw.circle(P(c1.at(0), c1.at(1)), radius: r * u, fill: white, stroke: 1.4pt + rgb("#222222"))
  // 上圆与两灰圆交集区域（中灰、浅灰块，用近似圆/椭圆填补示意）
  draw.circle(P(380, 430), radius: 185 * u, fill: rgb("#6E6E6E"), stroke: none)
  draw.circle(P(535, 430), radius: 172 * u, fill: rgb("#585858"), stroke: none)
  // 中央三圆交集（浅灰）
  draw.circle(P(470, 505), radius: 158 * u, fill: rgb("#7E7E7E"), stroke: none)
  // 重新描出三圆轮廓（白色上圆与灰圆边界）
  draw.circle(P(c1.at(0), c1.at(1)), radius: r * u, fill: none, stroke: 1.4pt + rgb("#222222"))
  draw.circle(P(c2.at(0), c2.at(1)), radius: r * u, fill: none, stroke: 1.4pt + rgb("#222222"))
  draw.circle(P(c3.at(0), c3.at(1)), radius: r * u, fill: none, stroke: 1.4pt + rgb("#222222"))

  // 文字标签
  draw.content(P(452, 58), anchor: "center", text(size: 16.2pt, weight: "bold")[DC 1])
  draw.content(P(445, 125), anchor: "center", text(size: 15.0pt, weight: "bold")[35])
  draw.content(P(125, 465), anchor: "center", text(size: 15.0pt, weight: "bold")[DC 2])
  draw.content(P(145, 590), anchor: "center", text(size: 15.0pt)[63])
  draw.content(P(800, 435), anchor: "center", text(size: 15.0pt, weight: "bold")[DC 3-4])
  draw.content(P(795, 520), anchor: "center", text(size: 15.0pt)[48])
  // 交集数字（白色/黑字）
  draw.content(P(325, 280), anchor: "center", text(size: 15.0pt, fill: white)[22])
  draw.content(P(650, 265), anchor: "center", text(size: 15.0pt, fill: white)[8])
  draw.content(P(495, 430), anchor: "center", text(size: 15.0pt, fill: white)[45])
  draw.content(P(510, 620), anchor: "center", text(size: 15.0pt, fill: white)[26])
})
