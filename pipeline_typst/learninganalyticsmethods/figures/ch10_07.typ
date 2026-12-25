// 图 10.7 各活动类型的平均时长（分钟）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 12cm, height: 12cm*760/1010, margin: 0pt)
#let W=1010.0
#let H=760.0
#let u=12.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(12.0, 12.0*H/W)
  let cols=(rgb(223,126,11),rgb(206,91,11),rgb(153,179,192),rgb(137,162,105),rgb(209,178,12),rgb(116,129,11),rgb(84,84,150),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219),rgb(233,157,9))
  let names=("应用","考核","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","搜索","理论")
  let vals=(1.0,3.6,0.3,0.3,8.8,0.2,0.9,0.7,4.1,0.2,2.3,0.2)
  let bx0=70.0
  let bx1=980.0
  let by0=50.0
  let by1=590.0
  rect(P(bx0,by0), P(bx1,by1), stroke: 0.5pt + black)
  for (i, v) in vals.enumerate() {
    let x=bx0 + (i + 0.5)/12.0*(bx1 - bx0)
    let w=44.0
    let h=v/10.0*(by1 - by0)
    rect(P(x - w/2, by1 - h), P(x + w/2, by1), fill: cols.at(i), stroke: none)
    T(P(x, by1 + 22), text(size: 8pt)[#names.at(i)], anchor: "east", rot: 55deg)
  }
  for v in (0,2,4,6,8,10) {
    let y=by1 - v/10.0*(by1 - by0)
    line(P(bx0 - 8, y), P(bx0, y))
    T(P(bx0 - 14, y), text(size: 8pt)[#v], anchor: "east")
  }
  T(P(22, (by0 + by1)/2), text(size: 10.5pt)[Mean time (in minutes)], anchor: "center", rot: -90deg)
  let labs=("应用","考核","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","搜索","理论")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 4)
    let row=calc.rem(i, 4)
    rect(P(160 + col*200.0, 670 + row*22.0), P(175 + col*200.0, 682 + row*22.0), fill: cols.at(i), stroke: none)
    T(P(182 + col*200.0, 676 + row*22.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
