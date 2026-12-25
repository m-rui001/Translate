// 图 13.2  简单证据的样貌：同一对照与 A/B/C/D 四组数据的 P 值比较
#set page(width: 15cm, height: 5.29cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1409
#let PXH = 497
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 纵轴：15（基线 y=401）到 40（y=78.5），每 1 单位 12.9 px
#let yv(v) = 401 - (v - 15) * 12.9

// 一组 5 个灰色实心圆
#let dots-group(x, ys) = {
  for y in ys {
    draw.circle(P(x, y), radius: 10.5 * u, fill: rgb(194, 194, 194), stroke: (paint: rgb(155, 155, 155), thickness: 0.4pt))
  }
}
// 显著性比较横线（两端向下短竖线）
#let bracket(x0, x1, y, label) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: black, thickness: 0.75pt))
  draw.line(P(x0, y), P(x0, y + 9), stroke: (paint: black, thickness: 0.75pt))
  draw.line(P(x1, y), P(x1, y + 9), stroke: (paint: black, thickness: 0.75pt))
  draw.content(P((x0 + x1) / 2, y - 13), text(size: fs(30))[#label])
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 坐标轴
  line(P(391.5, 22), P(391.5, 401), stroke: (paint: black, thickness: 0.75pt))
  line(P(391.5, 401), P(1080, 401), stroke: (paint: black, thickness: 0.75pt))
  for (v, long) in ((40, true), (35, false), (30, true), (25, false), (20, true)) {
    let y = yv(v)
    let len = if long { 13 } else { 8 }
    line(P(391.5 - len, y), P(391.5, y), stroke: (paint: black, thickness: 0.65pt))
    if long {
      content(P(358, y), text(size: fs(34))[#v])
    }
  }

  // 对照组 5 个空心圆
  for y in (268.5, 277.5, 286.5, 315.0, 336.5) {
    circle(P(485.3, y), radius: 10.2 * u, fill: white, stroke: (paint: rgb(85, 85, 85), thickness: 0.9pt))
  }

  // A–D 四组数据点
  dots-group(610.7, (141.0, 212.5, 255.6, 286.8, 320.8))
  dots-group(736.4, (189.5, 229.0, 238.0, 264.1, 298.0))
  dots-group(861.7, (154.3, 193.0, 201.5, 228.7, 262.7))
  dots-group(987.2, (111.5, 150.0, 160.0, 186.0, 220.0))

  // 横轴标签
  content(P(485.3, 432), text(size: fs(34))[对照])
  for (x, s) in ((610.7, "A"), (736.4, "B"), (861.7, "C"), (987.2, "D")) {
    content(P(x, 432), text(size: fs(34))[#s])
  }

  // P 值比较横线
  bracket(480, 985, 46.5, "P=0.0001")
  bracket(480, 864, 93.0, "P=0.001")
  bracket(478, 740, 139.5, "P=0.01")
  bracket(487, 610, 186.0, "P=0.05")
})
