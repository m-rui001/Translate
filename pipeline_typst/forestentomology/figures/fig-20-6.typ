// 图 20.6 抵抗力、韧性与转型的概念框架（坐标轴 + 三个圆角框）
// 原图 901×691 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 901
#let PH = 691
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

// 圆角矩形（通过多边形近似圆角）
#let round-box(x0, y0, x1, y1, r, fill: white, stroke: 2pt + rgb("#5B7FB4")) = {
  let pts = ()
  let corners = ((x0 + r, y0, 180, 270), (x1 - r, y0, 270, 360),
    (x1 - r, y1 - r, 0, 90), (x0 + r, y1 - r, 90, 180))
  // 依次：右上角、右下角、左下角、左上角
  let arcs = (
    (x1 - r, y0 + r, 270, 360),
    (x1 - r, y1 - r, 0, 90),
    (x0 + r, y1 - r, 90, 180),
    (x0 + r, y0 + r, 180, 270),
  )
  for (cx, cy, a0, a1) in arcs {
    for k in range(7) {
      let t = (a0 + (a1 - a0) * k / 6) * 1deg
      pts.push((cx + r * calc.cos(t), cy + r * calc.sin(t)))
    }
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(225, 570), P(225, 22), stroke: 2pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.8))
  draw.line(P(225, 570), P(885, 570), stroke: 2pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.8))

  // 左侧轴文字
  draw.content(P(72, 82), anchor: "center", text(size: 15pt, align(center)[促进 \ 变化]))
  draw.content(P(72, 462), anchor: "center", text(size: 15pt, align(center)[维持 \ 当前 \ 状态]))
  // 底部轴文字
  draw.content(P(340, 648), anchor: "center", text(size: 15pt, align(center)[减缓气候 \ 变化影响]))
  draw.content(P(760, 650), anchor: "center", text(size: 15pt, align(center)[促进适应性 \ 响应]))

  // 三个圆角框
  round-box(252, 385, 495, 512, 34, fill: white, stroke: 2pt + rgb("#5B7FB4"))
  draw.content(P(374, 450), anchor: "center", text(size: 18pt)[抵抗力])

  round-box(452, 212, 690, 375, 30, fill: rgb("#D9D9D9"), stroke: 2pt + rgb("#5B7FB4"))
  // 中部浅灰高亮条
  draw.rect(P(485, 270), P(652, 315), fill: rgb("#C9C9C9"), stroke: none)
  draw.content(P(570, 292), anchor: "center", text(size: 18pt)[韧性])

  round-box(645, 42, 878, 192, 26, fill: rgb("#7A7A7A"), stroke: 2pt + rgb("#5B7FB4"))
  draw.rect(P(678, 97), P(845, 142), fill: rgb("#6E6E6E"), stroke: none)
  draw.content(P(762, 120), anchor: "center", text(size: 18pt)[转型])
})
