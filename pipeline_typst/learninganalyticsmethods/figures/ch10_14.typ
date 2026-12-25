// 图 10.14 四个聚类簇的序列长度/时间变化曲线（2×2）。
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
  let cols=(rgb(223,126,11),rgb(206,91,11),rgb(153,179,192),rgb(137,162,105),rgb(209,178,12),rgb(116,129,11),rgb(84,84,150),rgb(188,52,12))
  let panels=((10.0,10.0,"1",4.5),(520.0,10.0,"2",9.0),(10.0,350.0,"3",7.5),(520.0,350.0,"4",8.5))
  for (px, py, title, peak) in panels {
    let bx0=px + 45.0
    let bx1=px + 465.0
    let by0=py + 36.0
    let by1=py + 290.0
    T(P((bx0 + bx1)/2, py + 14.0), text(size: 10pt, weight: "bold")[#title], anchor: "center")
    rect(P(bx0,by0), P(bx1,by1), stroke: 0.4pt + black)
    for s in range(0, 4) {
      let pts=()
      for k in range(0, 45) {
        let x=bx0 + k/44.0*(bx1 - bx0)
        let base=peak*(0.55 + 0.45*calc.sin(k*0.13 + s*1.1 + px*0.02))*calc.exp(-k/55.0)
        let v=calc.max(0.4, base - s*0.5)
        pts.push(P(x, by1 - v/10.0*(by1 - by0)))
      }
      line(..pts, stroke: 0.7pt + cols.at(calc.rem(s + calc.quo(py, 400), 8)))
    }
    for k in (1,4,7,10,14,18,22,26,30,34,38,42,48) {
      let x=bx0 + (k - 1)/47.0*(bx1 - bx0)
      T(P(x, by1 + 14.0), text(size: 6pt)[#k], anchor: "center")
    }
    T(P(px + 15.0, (by0 + by1)/2), text(size: 8pt)[Frequency], anchor: "center", rot: 90deg)
  }
  let labs=("应用","作业","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","社交","理论")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 4)
    let row=calc.rem(i, 4)
    rect(P(150 + col*200.0, 700 + row*22.0), P(165 + col*200.0, 712 + row*22.0), fill: cols.at(calc.rem(i, 8)), stroke: none)
    T(P(172 + col*200.0, 706 + row*22.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
