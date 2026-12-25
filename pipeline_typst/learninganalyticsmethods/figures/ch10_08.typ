// 图 10.8 层次聚类树与按簇组织的序列索引图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*870/1050, margin: 0pt)
#let W=1050.0
#let H=870.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(116,129,11),rgb(223,126,11),rgb(153,179,192),rgb(206,91,11),rgb(137,162,105),rgb(209,178,12),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219))
  // 左侧树
  let x0=35.0
  let x1=300.0
  for k in range(0, 170) {
    let y=30.0 + k*4.5
    let len=20.0 + calc.rem(k*41, 250)
    line(P(x1 - len, y), P(x1, y), stroke: 0.3pt + black)
    if calc.rem(k, 4) == 0 { line(P(x1 - len, y), P(x1 - len - 22.0, y + 2.0), stroke: 0.3pt + black) }
  }
  T(P(28, 420), text(size: 10pt)[clusters], anchor: "center", rot: 90deg)
  // 右侧序列条
  let bx0=420.0
  let bx1=800.0
  for k in range(0, 160) {
    let y=32.0 + k*4.6
    let prev=0.0
    for ci in range(0, 7) {
      let w=3.0 + calc.rem(k*7 + ci*13, 28)*0.55
      let col=cols.at(calc.rem(ci + calc.quo(k, 17), 10))
      line(P(bx0 + prev, y), P(bx0 + prev + w, y), stroke: 1.5pt + col)
      prev += w
      if prev > 370.0 { break }
    }
  }
  for k in range(1, 41) {
    let x=bx0 + (k - 1)/39.0*(bx1 - bx0)
    T(P(x, 810), text(size: 7pt)[#k], anchor: "center")
  }
  T(P(40, 420), text(size: 10.5pt)[clusters], anchor: "center", rot: 90deg)
  // 右边距标注
  T(P(870, 80), text(size: 9pt)[cluster 1], anchor: "west", rot: 90deg)
})
