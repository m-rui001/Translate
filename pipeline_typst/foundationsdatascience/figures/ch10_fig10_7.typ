// 图 10.7：包含半球的椭球、多胞体与分离超平面
#set page(width: 16cm, height: 9.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1834.0
#let PH = 1042.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let ellipse(cx, cy, rx, ry, stroke: 1.6pt + rgb("#1f4e79")) = {
  let pts = range(0, 73).map(i => {
    let t = i / 72 * 2 * calc.pi
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 蓝色圆（下半球边界包含在圆内）
  draw.circle(P(850, 586), radius: 338 * u, stroke: 2.0pt + rgb("#4a7ba6"), fill: none)
  // 红色横向椭圆
  ellipse(851, 447, 459, 203, stroke: 2.2pt + rgb("#c81e1e"))

  // 水平分离超平面
  draw.line(P(421, 568), P(1322, 568), stroke: 2.0pt + rgb("#333333"))

  // 多胞体（五边形）
  draw.line(P(690, 482), P(830, 398), P(1010, 468), P(950, 525), P(722, 552), close: true, stroke: 1.4pt)
  draw.content(P(835, 474), anchor: "center", text(size: 13pt)[多胞体])

  // 右侧文字
  draw.content(P(1350, 386), anchor: "north-west", text(size: 11pt)[
    包含半球的 \
    椭球
  ])
  draw.content(P(1350, 585), anchor: "north-west", text(size: 11pt)[
    分离超平面
  ])
})
