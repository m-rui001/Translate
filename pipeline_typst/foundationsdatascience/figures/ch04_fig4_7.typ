// 图 4.7：带边界条件（边界顶点为黑色）的调和函数示意（左：边界值；右：内部解）
#set page(width: 15cm, height: 8.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1584.0
#let PH = 887.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 画一幅图（dx 为水平平移）；boundary 是外五边形顶点，inner 是内三角形顶点
#let draw-fig(dx, inner-labels) = {
  let outer = (
    (340, 100),  // 顶部 6
    (105, 265),  // 左 1
    (555, 265),  // 右 8
    (195, 520),  // 左下 5
    (465, 520),  // 右下 3
  )
  let inner = (
    (340, 250),  // 上
    (265, 375),  // 左下
    (420, 375),  // 右下
  )
  let o = outer.map(p => (p.at(0) + dx, p.at(1)))
  let inn = inner.map(p => (p.at(0) + dx, p.at(1)))
  // 外圈五边形
  for i in range(5) {
    draw.line(P(..o.at(i)), P(..o.at(calc.rem(i + 1, 5))), stroke: 0.9pt)
  }
  // 内三角形
  for i in range(3) {
    draw.line(P(..inn.at(i)), P(..inn.at(calc.rem(i + 1, 3))), stroke: 0.9pt)
  }
  // 外顶点与内顶点的连接
  let conn = (
    (0, 0), (1, 0), (2, 0),
    (3, 1), (3, 2), (4, 1), (4, 2),
    (0, 1), (1, 1), (2, 2), (4, 2),
  )
  for (a, b) in ((0, 0), (1, 0), (2, 0), (3, 1), (3, 2), (4, 1), (4, 2), (1, 0), (2, 0)) {
    draw.line(P(..o.at(a)), P(..inn.at(b)), stroke: 0.9pt)
  }
  // 顶点
  for p in o { draw.circle(P(..p), radius: 11 * u, fill: black) }
  for p in inn { draw.circle(P(..p), radius: 11 * u, fill: white, stroke: 1.6pt) }
  // 外层边界值
  let bl = ("6", "1", "8", "5", "3")
  let bpos = ((340, 35), (45, 265), (615, 265), (195, 585), (465, 585))
  for i in range(5) {
    draw.content(P(bpos.at(i).at(0) + dx, bpos.at(i).at(1)), anchor: "center", text(size: 15pt)[#bl.at(i)])
  }
  // 内层值（右图才有）
  if inner-labels != none {
    for (i, p) in inner.enumerate() {
      let off = if i == 0 { (40, 0) } else if i == 1 { (0, 48) } else { (0, 48) }
      draw.content(P(p.at(0) + dx + off.at(0), p.at(1) + off.at(1)), anchor: "center", text(size: 14pt)[#inner-labels.at(i)])
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  draw-fig(0, none)
  draw-fig(820, ("5", "4", "5"))

  // 说明文字
  draw.content(P(30, 660), anchor: "north-west", text(size: 13pt)[
    Graph with boundary vertices \
    dark and boundary conditions \
    specified.
  ])
  draw.content(P(850, 660), anchor: "north-west", text(size: 13pt)[
    Values of harmonic function \
    satisfying boundary conditions \
    where the edge weights at \
    each vertex are equal
  ])
})
