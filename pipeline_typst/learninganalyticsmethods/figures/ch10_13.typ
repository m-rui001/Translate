// 图 10.13 四个聚类簇中各活动类型的平均时长（2×2 柱状图）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*800/1040, margin: 0pt)
#let W=1040.0
#let H=800.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(223,126,11),rgb(206,91,11),rgb(153,179,192),rgb(137,162,105),rgb(209,178,12),rgb(116,129,11),rgb(84,84,150),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219),rgb(233,157,9))
  let names=("应用","考核","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","搜索","理论")
  let panels=((10.0,10.0,"1",(3.0,0.5,0.3,0.2,0.2,0.7,2.8,1.2,2.0,0.4,1.6,0.8)),
    (520.0,10.0,"2",(1.4,0.2,0.2,0.1,0.1,0.2,0.2,0.6,0.3,0.1,0.3,0.2)),
    (10.0,360.0,"3",(2.0,0.2,0.3,0.1,0.1,0.2,3.6,0.2,2.4,0.1,0.6,0.2)),
    (520.0,360.0,"4",(2.2,0.2,0.2,0.1,0.1,0.2,0.7,0.2,0.8,0.1,0.2,0.1)))
  for (px, py, title, vals) in panels {
    let bx0=px + 40.0
    let bx1=px + 460.0
    let by0=py + 36.0
    let by1=py + 280.0
    T(P((bx0 + bx1)/2, py + 14.0), text(size: 10pt, weight: "bold")[#title], anchor: "center")
    rect(P(bx0,by0), P(bx1,by1), stroke: 0.4pt + black)
    for (i, v) in vals.enumerate() {
      let x=bx0 + (i + 0.5)/12.0*(bx1 - bx0)
      let h=v/4.0*(by1 - by0)
      rect(P(x - 11.0, by1 - h), P(x + 11.0, by1), fill: cols.at(i), stroke: none)
      T(P(x, by1 + 14.0), text(size: 5.5pt)[#names.at(i)], anchor: "east", rot: 55deg)
    }
    for v in (0,2,4) {
      let y=by1 - v/4.0*(by1 - by0)
      line(P(bx0 - 6, y), P(bx0, y))
      T(P(bx0 - 10, y), text(size: 7pt)[#v], anchor: "east")
    }
    T(P(px + 14.0, (by0 + by1)/2), text(size: 8pt)[Duration], anchor: "center", rot: 90deg)
  }
  let labs=("应用","作业","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","社交","理论")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 4)
    let row=calc.rem(i, 4)
    rect(P(150 + col*200.0, 700 + row*22.0), P(165 + col*200.0, 712 + row*22.0), fill: cols.at(calc.rem(i, 10)), stroke: none)
    T(P(172 + col*200.0, 706 + row*22.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
