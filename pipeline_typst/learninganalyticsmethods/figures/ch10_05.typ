// 图 10.5 最频繁学习序列随时间的累计频数（堆叠面积图）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*760/1240, margin: 0pt)
#let W=1240.0
#let H=760.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(116,129,11),rgb(223,126,11),rgb(153,179,192),rgb(206,91,11),rgb(137,162,105),rgb(209,178,12),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219),rgb(84,84,150),rgb(233,157,9))
  let bx0=95.0
  let bx1=1205.0
  let by0=35.0
  let by1=640.0
  rect(P(bx0,by0), P(bx1,by1), stroke: 0.5pt + black)
  // 生成 12 个状态层的连续堆叠面积（确定性伪随机波动）
  let steps=70
  let base=()
  for k in range(0, steps) {
    let acc=0.0
    let row=()
    for ci in range(0, 12) {
      let r=(0.25 + 0.75*calc.abs(calc.sin(k*0.31 + ci*1.7)))*(0.6 + 1.1*calc.exp(-calc.pow((ci - 5)/4.0, 2)))
      if ci == 0 { r=r*0.8 }
      acc += r
      row.push(acc)
    }
    base.push((row, acc))
  }
  let maxv=0.0
  for b in base { if b.at(1) > maxv { maxv=b.at(1) } }
  for ci in range(0, 12) {
    let pts=()
    for k in range(0, steps) {
      let x=bx0 + k/(steps - 1.0)*(bx1 - bx0)
      let prev=if ci == 0 { 0.0 } else { base.at(k).at(0).at(ci - 1) }
      let val=base.at(k).at(0).at(ci)
      pts.push(P(x, by1 - prev/maxv*(by1 - by0)))
    }
    for k in range(steps - 1, -1, step: -1) {
      let x=bx0 + k/(steps - 1.0)*(bx1 - bx0)
      let val=base.at(k).at(0).at(ci)
      pts.push(P(x, by1 - val/maxv*(by1 - by0)))
    }
    line(..pts, close: true, fill: cols.at(ci), stroke: none)
  }
  for k in range(1, 29) {
    let x=bx0 + (k - 1)/27.0*(bx1 - bx0)
    T(P(x, by1 + 22), text(size: 7pt)[#k], anchor: "center")
  }
  T(P(40, (by0 + by1)/2), text(size: 11pt)[Frequency], anchor: "center", rot: -90deg)
  T(P((bx0 + bx1)/2, by1 + 55), text(size: 11pt)[时间], anchor: "center")
  let labs=("应用","讲解","反馈","小组作业","学习分析类型","社交","作业","伦理","常规","说明","实践","理论")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 4)
    let row=calc.rem(i, 4)
    rect(P(120 + col*270.0, 700 + row*20.0), P(135 + col*270.0, 712 + row*20.0), fill: cols.at(i), stroke: none)
    T(P(142 + col*270.0, 706 + row*20.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
