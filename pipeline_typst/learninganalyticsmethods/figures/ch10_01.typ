// 图 10.1 三个学习时段中的相继点击（竖线）与不活动期。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*420/1300, margin: 0pt)
#let W=1300.0
#let H=420.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let y0=120.0
  let y1=300.0
  let xs=((60.0,9),(390.0,8),(760.0,15))
  for (st, n) in xs {
    for k in range(0, n) {
      line(P(st + k*22.0, y0), P(st + k*22.0, y1), stroke: 1.2pt + black)
    }
  }
  T(P(530, 150), text(size: 22pt)[Inactivity], anchor: "center")
  T(P(690, 150), text(size: 22pt)[Inactivity], anchor: "center")
  T(P(165, 370), text(size: 20pt)[Session 1], anchor: "center")
  T(P(480, 370), text(size: 20pt)[Session 2], anchor: "center")
  T(P(900, 370), text(size: 20pt)[Session 3], anchor: "center")
})
