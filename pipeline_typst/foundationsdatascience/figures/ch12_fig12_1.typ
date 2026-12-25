// 图 12.1：用阶梯矩形面积上下夹逼曲线下的积分（调和级数界）
#set page(width: 15cm, height: 6.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1330.0
#let PH = 564.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴：原点在左下 (80, 482)
  let ox = 80
  let oy = 482
  draw.line(P(ox, 8), P(ox, oy), stroke: 1.3pt)
  draw.line(P(ox, oy), P(1285, oy), stroke: 1.3pt)

  // 五个阶梯矩形（从 m-1 到 n+1）
  let rects = (
    (80, 190, 180),
    (190, 320, 260),
    (320, 435, 315),
    (435, 550, 355),
    (550, 665, 382),
  )
  for (x0, x1, yt) in rects {
    draw.line(P(x0, yt), P(x1, yt), P(x1, oy), stroke: 1.1pt)
  }

  // 曲线 f(x) = 1/x 形状：通过各阶梯右上角并向右延伸
  let anchors = (
    (80, 10), (190, 180), (320, 260), (435, 315), (550, 355),
    (665, 382), (900, 415), (1040, 428),
  )
  let curve = ()
  for i in range(anchors.len() - 1) {
    let (xa, ya) = anchors.at(i)
    let (xb, yb) = anchors.at(i + 1)
    for j in range(8) {
      let t = j / 8
      curve.push(P(xa + (xb - xa) * t, ya + (yb - ya) * t))
    }
  }
  curve.push(P(1040, 428))
  draw.line(..curve, stroke: 1.4pt)

  // x 轴标签：m-1、m、n、n+1
  draw.content(P(65, 522), anchor: "center", text(size: 20pt)[$m - 1$])
  draw.content(P(190, 522), anchor: "center", text(size: 20pt)[$m$])
  draw.content(P(540, 522), anchor: "center", text(size: 20pt)[$n$])
  draw.content(P(650, 522), anchor: "center", text(size: 20pt)[$n + 1$])

  // 顶部放大的积分不等式
  draw.content(P(880, 130), anchor: "center", text(size: 14pt)[$
    integral_(x = m)^(n + 1) f(x) dif x <= sum_(i = m)^n f(i) <= integral_(x = m - 1)^n f(x) dif x
  $])
})
