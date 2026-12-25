// 图 10.18：8 输入、5 隐藏、3 输出的多层前馈网络
#import "../fig_common.typ": *
#let W = 1381
#let H = 1576
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 输入层 8 个（x1..x8，另加偏置），隐藏层 5 个，输出层 3 个
  let cols = (8, 5, 3)
  let xs = (330, 760, 1180)
  let y0 = 788
  let dy = 175
  for (li, n) in cols.enumerate() {
    let x = xs.at(li)
    // 层标题
    let title = ("输入层", "隐藏层", "输出层").at(li)
    draw.content(P(x, 40), text(font: ("Times New Roman",), size: 22pt, weight: "bold", title), anchor: "center", padding: 0pt)
    for k in range(n) {
      let y = y0 + (k - (n - 1) / 2) * dy
      // 边（先画线再画节点）
      if li < 2 {
        let n2 = cols.at(li + 1)
        for m in range(n2) {
          let y2 = y0 + (m - (n2 - 1) / 2) * dy
          draw.line(P(x + 26, y), P(xs.at(li + 1) - 26, y2), stroke: (paint: black, thickness: 0.7pt))
        }
      }
    }
  }
  for (li, n) in cols.enumerate() {
    let x = xs.at(li)
    for k in range(n) {
      let y = y0 + (k - (n - 1) / 2) * dy
      draw.circle(P(x, y), radius: 26 * u, fill: white, stroke: black, w: 1.4pt)
    }
  }
  // 输入箭头与标签
  for k in range(8) {
    let y = y0 + (k - 3.5) * dy
    let l = if k < 4 { "x_" + str(k + 1) } else { "x_" + str(k + 1) }
    draw.line(P(190, y), P(300, y), stroke: (paint: black, thickness: 1.4pt))
    poly(P, ((288, y - 8), (306, y), (288, y + 8)), fill: black, stroke: none, close: true)
    draw.content(P(170, y), text(size: 16pt, l), anchor: "center", padding: 0pt)
  }
  // 输出箭头与标签
  for k in range(3) {
    let y = y0 + (k - 1) * dy
    draw.line(P(1210, y), P(1320, y), stroke: (paint: black, thickness: 1.4pt))
    poly(P, ((1308, y - 8), (1326, y), (1308, y + 8)), fill: black, stroke: none, close: true)
    draw.content(P(1350, y), text(size: 16pt, "y_" + str(k + 1)), anchor: "center", padding: 0pt)
  }
  // 偏置节点
  draw.circle(P(200, 90), radius: 22 * u, fill: white, stroke: black, w: 1.4pt)
  draw.content(P(200, 88), text(size: 15pt, "1"), anchor: "center", padding: 0pt)
  for k in range(5) {
    let y = y0 + (k - 2) * dy
    draw.line(P(220, 100), P(736, y), stroke: (paint: black, thickness: 0.7pt))
  }
  // 隐藏层偏置
  draw.circle(P(650, 90), radius: 22 * u, fill: white, stroke: black, w: 1.4pt)
  draw.content(P(650, 88), text(size: 15pt, "1"), anchor: "center", padding: 0pt)
  for k in range(3) {
    let y = y0 + (k - 1) * dy
    draw.line(P(670, 100), P(1156, y), stroke: (paint: black, thickness: 0.7pt))
  }
})
