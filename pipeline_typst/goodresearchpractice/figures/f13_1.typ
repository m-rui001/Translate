// 图 13.1  P = 0.04 与 P = 0.06 并没有太大差别（两组伪数据点图）
#set page(width: 15cm, height: 5.11cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1409
#let PXH = 480
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 纵轴：15（基线 y=385）到 30（y=104.5），每 1 单位 18.7 px
#let yv(v) = 385 - (v - 15) * 18.7

#let panel(ax, dots-test, title, xc, xtest, xlab-test) = {
  // 坐标轴
  draw.line(P(ax, 22), P(ax, 385), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(ax, 385), P(ax + 486, 385), stroke: (paint: black, thickness: 0.7pt))
  // 刻度：30、25、20
  for (v, long) in ((30, true), (25, false), (20, true)) {
    let y = yv(v)
    let len = if long { 14 } else { 8 }
    draw.line(P(ax - len, y), P(ax, y), stroke: (paint: black, thickness: 0.65pt))
    if long {
      draw.content(P(ax - 30, y), text(size: fs(31))[#v])
    }
  }
  // 标题
  draw.content(P(xc + 119, 52), text(size: fs(33))[#title])

  // 对照组空心圆（5 个）
  for yy in (212.5, 223.5, 235.5, 277.5, 305.5) {
    draw.circle(P(xc, yy), radius: 10.2 * u, fill: white, stroke: (paint: rgb(85, 85, 85), thickness: 0.9pt))
  }
  // 测试组灰色实心圆（5 个）
  for yy in dots-test {
    draw.circle(P(xtest, yy), radius: 10.2 * u, fill: rgb(194, 194, 194), stroke: (paint: rgb(155, 155, 155), thickness: 0.4pt))
  }
  // 横轴分组标签
  draw.content(P(xc, 425), text(size: fs(33))[对照])
  draw.content(P(xtest, 425), text(size: fs(33))[#xlab-test])
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 左：P = 0.06（Test 1 点：29.6, 26.0, 25.0?, 20.9, 19.3）
  panel(186.5, (122.6, 177.5, 187.5, 227.6, 275.4), "P=0.06", 336, 527.5, "测试 1")
  // 右：P = 0.04
  panel(798.5, (114.6, 170.5, 181.0, 219.6, 267.4), "P=0.04", 945.5, 1137.5, "测试 2")
})
