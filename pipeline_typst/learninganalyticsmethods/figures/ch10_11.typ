// 图 10.11 四个聚类簇的状态分布堆叠面积图（2×2）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*830/1040, margin: 0pt)
#let W=1040.0
#let H=830.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(116,129,11),rgb(223,126,11),rgb(153,179,192),rgb(206,91,11),rgb(137,162,105),rgb(209,178,12),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219))
  let panels=((10.0,10.0,"1"),(520.0,10.0,"2"),(10.0,340.0,"3"),(520.0,340.0,"4"))
  for (px, py, title) in panels {
    let bx0=px + 40.0
    let bx1=px + 460.0
    let by0=py + 35.0
    let by1=py + 270.0
    T(P((bx0 + bx1)/2, py + 12.0), text(size: 10pt, weight: "bold")[#title], anchor: "center")
    rect(P(bx0,by0), P(bx1,by1), stroke: 0.4pt + black)
    for k in range(0, 70) {
      let x0=bx0 + k/70.0*(bx1 - bx0)
      let x1=bx0 + (k + 1)/70.0*(bx1 - bx0)
      let acc=0.0
      for ci in range(0, 7) {
        let w=0.10 + 0.16*calc.abs(calc.sin(k*0.19 + ci*1.4 + px*0.013))
        let y0=by1 - acc/1.3*(by1 - by0)
        let y1=by1 - (acc + w)/1.3*(by1 - by0)
        rect(P(x0, y0), P(x1, y1), fill: cols.at(calc.rem(ci + calc.quo(px + py, 300), 7)), stroke: none)
        acc += w
      }
    }
    for k in (1,8,15,22,29,36,43,48) {
      let x=bx0 + (k - 1)/47.0*(bx1 - bx0)
      T(P(x, by1 + 14.0), text(size: 6pt)[#k], anchor: "center")
    }
    T(P(px + 15.0, (by0 + by1)/2), text(size: 8pt)[Frequency], anchor: "center", rot: 90deg)
  }
  let labs=("应用","作业","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","社交","理论")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 4)
    let row=calc.rem(i, 4)
    rect(P(130 + col*210.0, 730 + row*22.0), P(145 + col*210.0, 742 + row*22.0), fill: cols.at(calc.rem(i, 10)), stroke: none)
    T(P(152 + col*210.0, 736 + row*22.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
