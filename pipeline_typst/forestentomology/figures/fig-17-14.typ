// 图 17.14 林分抗性与甲虫数量关系（暴发 vs 常态概念图）
// 原图 903×733 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 733
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

// 空心块状箭头（水平/竖直）
#let block-arrow(x0, y0, x1, y1, dir: "right") = {
  let sh = 34  // 箭杆半宽
  let hw = 70  // 箭头半宽
  let hl = 55  // 箭头长度
  if dir == "right" {
    // 从右向左指（箭尖在 x0）
    let pts = (
      (x0, y0), (x0 + hl, y0 - hw), (x0 + hl, y0 - sh),
      (x1, y0 - sh), (x1, y0 + sh), (x0 + hl, y0 + sh),
      (x0 + hl, y0 + hw),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
      fill: white, stroke: 1.4pt + rgb("#222222"))
  } else {
    // 向上指（箭尖在 y0）
    let pts = (
      (x0, y0), (x0 - hw, y0 + hl), (x0 - sh, y0 + hl),
      (x0 - sh, y1), (x0 + sh, y1), (x0 + sh, y0 + hl),
      (x0 + hw, y0 + hl),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
      fill: white, stroke: 1.4pt + rgb("#222222"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  let x0 = 118
  let y0 = 640
  let x1 = 880
  let y1 = 30
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.5pt + rgb("#333333"))
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.5pt + rgb("#333333"))

  // 指数上升曲线（左下 → 右上）
  let curve = ()
  for k in range(80) {
    let t = k / 79
    let x = x0 + 3 + (x1 - x0 - 120) * t
    let y = y0 - 10 - (y0 - y1 - 40) * (calc.pow(t, 3.2) * 0.95 + 0.03 * t)
    curve.push(P(x, y))
  }
  draw.line(..curve, stroke: 2pt + rgb("#111111"))

  // 两个空心箭头
  block-arrow(760, 315, 855, 315, dir: "right")  // 向右（指向曲线）
  block-arrow(490, 470, 615, 615, dir: "up")     // 向上

  // 中文标注
  draw.content(P(285, 150), anchor: "center", text(size: 18pt)[暴发])
  draw.content(P(665, 500), anchor: "center", text(size: 18pt)[常态])
  draw.content(P(650, 300), anchor: "center", text(size: 17pt)[干旱])
  draw.content(P(700, 360), anchor: "center", text(size: 13pt)[竞争])
  draw.content(P(645, 400), anchor: "center", text(size: 18pt)[衰老])
  draw.content(P(745, 450), anchor: "center", text(size: 15pt)[寄主丰富])
  draw.content(P(690, 470), anchor: "center", text(size: 17pt)[温度适宜])

  // y 轴标题（竖排两列：甲虫 + 数量 + 上箭头）
  draw.content(P(46, 360), anchor: "center", text(size: 18pt)[#rotate(-90deg, reflow: true)[甲虫]])
  draw.content(P(88, 360), anchor: "center", text(size: 18pt)[#rotate(-90deg, reflow: true)[数量]])
  // 上箭头（细）
  draw.line(P(88, 185), P(88, 145), stroke: 1.6pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.8))

  // x 轴标题 + 右箭头
  draw.content(P(430, 690), anchor: "center", text(size: 18pt)[林分抗性])
  draw.line(P(770, 688), P(840, 688), stroke: 1.6pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.8))
})
