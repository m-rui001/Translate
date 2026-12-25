// 原图 p258_x876.jpeg：三种条件下引出式教学动作选择次数（柱状图 + 误差线）
#set page(width: 11cm, height: 11 * 446 / 444 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 444
#let H = 446
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)

// 纵轴刻度：0 在 y=390，每 1 单位 123 像素
#let y0 = 390.0
#let unit = 123.0
#let vy(v) = y0 - v * unit

// 三根柱：x 范围、均值、95% 置信区间
#let bars = (
  (x0: 82, x1: 142, mean: 1.41, lo: 1.14, hi: 1.72, label: "对照组", n: "n = 63"),
  (x0: 210, x1: 270, mean: 2.25, lo: 1.93, hi: 2.56, label: "WISE 培训", n: "n = 65"),
  (x0: 337, x1: 397, mean: 2.69, lo: 2.41, hi: 3.01, label: "TM 培训", n: "n = 57"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 灰色面板
  draw.rect(P(40, 21), P(441, 410), fill: rgb("#e8e8e8"), stroke: none)

  // 水平主/次网格线（白色）
  for v in (0.5, 1.5, 2.5) {
    draw.line(P(40, vy(v)), P(441, vy(v)), stroke: 0.45pt + luma(245))
  }
  for v in (0, 1, 2, 3) {
    draw.line(P(40, vy(v)), P(441, vy(v)), stroke: 0.7pt + white)
    draw.content(P(34, vy(v)), text(size: 10pt, fill: luma(45), str(v)), anchor: "east")
    draw.line(P(40, vy(v)), P(46, vy(v)), stroke: 0.7pt + luma(60))
  }
  // 竖向网格线（分类中心）
  for x in (112, 240, 367) {
    draw.line(P(x, 21), P(x, 410), stroke: 0.6pt + white)
  }

  // 柱体与误差线
  for b in bars {
    draw.rect(P(b.x0, vy(b.mean)), P(b.x1, y0), fill: rgb("#9dcedf"), stroke: 0.8pt + luma(35))
    // 误差线（黑色粗竖线）
    draw.line(P((b.x0 + b.x1) / 2, vy(b.hi)), P((b.x0 + b.x1) / 2, vy(b.lo)), stroke: 2pt + black)
    // 样本量标注
    draw.content(P((b.x0 + b.x1) / 2, 381), text(size: 9.5pt, weight: "bold", fill: black, b.n), anchor: "center")
    // 横轴刻度标签
    draw.line(P((b.x0 + b.x1) / 2, 410), P((b.x0 + b.x1) / 2, 417), stroke: 0.7pt + luma(40))
    draw.content(P((b.x0 + b.x1) / 2, 424), text(size: 10pt, fill: luma(40), b.label), anchor: "center")
  }

  // 坐标轴标题
  draw.content(P(11, 205), text(size: 10.5pt, fill: luma(30), rotate(-90deg, reflow: true)[选用的引出式教学动作]), anchor: "center")
  draw.content(P(220, 437), text(size: 11pt, fill: luma(30), "条件"), anchor: "center")
})
