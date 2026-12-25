// 图 13.18：具有多个隐藏层的 CNN 特征图尺寸变化
#import "../fig_common.typ": *
#let W = 1381
#let H = 707
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let slab(x, y, w, h, d, front, side, top) = {
    poly(P, ((x, y), (x + w, y), (x + w, y + h), (x, y + h)), fill: front, stroke: black, w: 1.4pt, close: true)
    poly(P, ((x, y), (x + d, y - d), (x + w + d, y - d), (x + w, y)), fill: top, stroke: black, w: 1.4pt, close: true)
    poly(P, ((x + w, y), (x + w + d, y - d), (x + w + d, y + h - d), (x + w, y + h)), fill: side, stroke: black, w: 1.4pt, close: true)
  }
  // 输入图像块
  slab(30, 140, 180, 400, 60, rgb("#f2f2f2"), rgb("#d8d8d8"), rgb("#eeeeee"))
  draw.circle(P(120, 330), radius: (32 * u, 150 * u), fill: rgb("#e8c020"), stroke: rgb("#b09010"), w: 0.8pt)
  poly(P, ((80, 380), (45, 530), (85, 515), (120, 555), (155, 515), (195, 530), (160, 380)), fill: rgb("#6aaa30"), stroke: rgb("#3a7a20"), w: 0.8pt, close: true)
  draw.content(P(185, 330), text(font: ("Arial",), size: 17pt, "256"), anchor: "west", padding: 0pt)
  draw.content(P(120, 580), text(font: ("Arial",), size: 17pt, "256"), anchor: "center", padding: 0pt)
  draw.content(P(24, 580), text(font: ("Arial",), size: 16pt, "3"), anchor: "center", padding: 0pt)
  draw.content(P(120, 660), text(font: ("Arial",), size: 19pt, "输入层"), anchor: "center", padding: 0pt)
  // 隐藏层 1（蓝色特征图）
  slab(420, 120, 200, 420, 60, rgb("#7f93c8"), rgb("#5a72a8"), rgb("#7fc8e0"))
  draw.content(P(540, 310), text(font: ("Arial",), size: 17pt, "250"), anchor: "west", padding: 0pt)
  draw.content(P(500, 590), text(font: ("Arial",), size: 17pt, "250"), anchor: "center", padding: 0pt)
  draw.content(P(425, 590), text(font: ("Arial",), size: 16pt, "6"), anchor: "center", padding: 0pt)
  draw.content(P(540, 660), text(font: ("Arial",), size: 19pt, "Hidden layer 1"), anchor: "center", padding: 0pt)
  // 隐藏层 2（绿色特征图）
  slab(830, 120, 210, 420, 60, rgb("#5ac83a"), rgb("#3a9a28"), rgb("#7fe06a"))
  draw.content(P(965, 310), text(font: ("Arial",), size: 17pt, "244"), anchor: "west", padding: 0pt)
  draw.content(P(920, 590), text(font: ("Arial",), size: 17pt, "244"), anchor: "center", padding: 0pt)
  draw.content(P(840, 590), text(font: ("Arial",), size: 16pt, "10"), anchor: "center", padding: 0pt)
  draw.content(P(930, 660), text(font: ("Arial",), size: 19pt, "Hidden layer 2"), anchor: "center", padding: 0pt)
  // 箭头与卷积说明
  arrow(P, 290, 330, 410, 330, w: 2pt, size: 8pt)
  ctext-lines(P, 330, 400, ("CONV,", "ReLU", "7 × 7 × 3", "filters"), size: 13pt, lh: 26, font: ("Arial",))
  arrow(P, 700, 330, 815, 330, w: 2pt, size: 8pt)
  ctext-lines(P, 740, 400, ("CONV,", "ReLU", "7 × 7 × 6", "filters"), size: 13pt, lh: 26, font: ("Arial",))
  arrow(P, 1130, 330, 1250, 330, w: 2pt, size: 8pt)
  ctext-lines(P, 1180, 400, ("CONV,", "ReLU"), size: 13pt, lh: 26, font: ("Arial",))
  for i in range(4) { draw.circle(P(1300 + i * 18, 330), radius: 4 * u, fill: black, stroke: none) }
})
