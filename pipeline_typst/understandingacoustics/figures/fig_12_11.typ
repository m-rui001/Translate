// 图 12.11 两个相距 d 的相干点源：r1、r2、r、θ 与远场几何
#set page(width: 10.6cm, height: 12.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 647
#let u = 10.6 / W * 1cm
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2c3fa8")
#let red = rgb("#b02a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 竖直红轴
  draw.line(P(70, 300), P(70, 25), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.line(P(70, 400), P(70, 605), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.content(P(70, 14), anchor: "center", text(size: 10pt, fill: red)[$theta = +90°$])
  draw.content(P(70, 628), anchor: "center", text(size: 10pt, fill: red)[$theta = -90°$])
  // 两个蓝色点源
  draw.circle(P(62, 190), radius: 28 * u, fill: white, stroke: 1.4pt + blue)
  draw.circle(P(62, 190), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(62, 520), radius: 28 * u, fill: white, stroke: 1.4pt + blue)
  draw.circle(P(62, 520), radius: 5 * u, fill: ink, stroke: none)
  // 水平轴
  draw.line(P(65, 338), P(530, 338), stroke: 1.4pt + ink)
  // 到远场点（右上角）的声线
  let T = P(520, 28)
  draw.line(P(70, 338), T, stroke: 1.4pt + ink)
  draw.line(P(62, 190), T, stroke: 1.4pt + blue)
  draw.line(P(62, 520), T, stroke: 1.4pt + blue)
  draw.content(P(240, 62), anchor: "center", rotate(-33deg, reflow: true, text(size: 11pt, fill: blue)[$r_2$]))
  draw.content(P(345, 215), anchor: "center", rotate(-40deg, reflow: true, text(size: 11pt, fill: blue)[$r_1$]))
  draw.content(P(230, 175), anchor: "center", rotate(-30deg, reflow: true, text(size: 11pt, fill: ink)[$r$]))
  // θ 弧
  let arc = ()
  for k in range(15) {
    let a = -29deg + k * (29deg / 14)
    arc.push(P(70 + 112 * calc.cos(a), 338 - 112 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.3pt + ink)
  draw.content(P(180, 322), anchor: "center", text(size: 11pt)[$theta$])
  // d 尺寸箭头
  draw.line(P(25, 190), P(25, 325), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(25, 350), P(25, 505), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(22, 340), anchor: "east", text(size: 11pt, style: "italic")[d])
  // 虚线垂线与直角符号
  draw.line(P(62, 190), P(138, 272), stroke: 1pt + ink, dash: "dashed")
  draw.line(..(P(118, 262), P(128, 252), P(138, 260)), stroke: 1pt + ink)
  draw.line(P(62, 520), P(160, 385), stroke: 1pt + ink, dash: "dashed")
  draw.line(..(P(140, 384), P(150, 396), P(142, 406)), stroke: 1pt + ink)
})
