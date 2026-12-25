// 图 10.6 状态序列聚类树与序列索引图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*810/1240, margin: 0pt)
#let W=1240.0
#let H=810.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(116,129,11),rgb(223,126,11),rgb(153,179,192),rgb(206,91,11),rgb(137,162,105),rgb(209,178,12),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219))
  // 上半部：树状图（横向叶）
  let x0=45.0
  let x1=360.0
  for k in range(0, 120) {
    let y=25.0 + k*4.0
    let len=10.0 + calc.rem(k*37, 290)
    line(P(x1 - len, y), P(x1, y), stroke: 0.3pt + black)
    if calc.rem(k, 3) == 0 { line(P(x1 - len, y), P(x1 - len - 35.0, y + 2.0), stroke: 0.3pt + black) }
  }
  T(P(30, 150), text(size: 11pt)[clusters], anchor: "center", rot: 90deg)
  // 下半部：序列索引图
  let bx0=480.0
  let bx1=1200.0
  let by0=430.0
  let by1=680.0
  for k in range(0, 100) {
    let y=by0 + k*(by1 - by0)/100.0
    let prev=0.0
    for ci in range(0, 5) {
      let w=(15.0 + calc.rem(k*7 + ci*11, 60)*2.2)
      let col=cols.at(calc.rem(ci + calc.quo(k, 12), 10))
      line(P(prev + bx0, y), P(prev + w + bx0, y), stroke: 1.4pt + col)
      prev += w
      if prev > 650.0 { break }
    }
  }
  for k in range(1, 41) {
    let x=bx0 + (k - 1)/39.0*(bx1 - bx0)
    T(P(x, by1 + 24), text(size: 7pt)[#k], anchor: "center")
  }
  T(P(40, (by0 + by1)/2), text(size: 11pt)[clusters], anchor: "center", rot: -90deg)
})
