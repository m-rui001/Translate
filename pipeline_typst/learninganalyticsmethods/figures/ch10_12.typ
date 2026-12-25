// 图 10.12 两簇的序列索引图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*760/1040, margin: 0pt)
#let W=1040.0
#let H=760.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(116,129,11),rgb(223,126,11),rgb(153,179,192),rgb(206,91,11),rgb(137,162,105),rgb(209,178,12),rgb(188,52,12),rgb(235,177,15),rgb(103,101,157),rgb(190,187,219))
  for (px, title) in ((20.0,"1"),(530.0,"2")) {
    let bx0=px + 35.0
    let bx1=px + 460.0
    let by0=40.0
    let by1=610.0
    T(P((bx0 + bx1)/2, 18.0), text(size: 11pt, weight: "bold")[#title], anchor: "center")
    rect(P(bx0,by0), P(bx1,by1), stroke: 0.4pt + black)
    for k in range(0, 150) {
      let y=by0 + 4 + k*3.75
      let prev=0.0
      for ci in range(0, 7) {
        let w=6.0 + calc.rem(k*7 + ci*13 + px*0.1, 42)*1.0
        let col=cols.at(calc.rem(ci + calc.quo(k, 15) + calc.quo(px, 300), 10))
        line(P(bx0 + prev, y), P(bx0 + prev + w, y), stroke: 1.5pt + col)
        prev += w
        if prev > 420.0 { break }
      }
    }
    for k in range(1, 41) {
      let x=bx0 + (k - 1)/39.0*(bx1 - bx0)
      T(P(x, by1 + 24.0), text(size: 7pt)[#k], anchor: "center")
    }
    T(P(px + 12.0, (by0 + by1)/2), text(size: 9pt)[clusters], anchor: "center", rot: 90deg)
  }
  let labs=("应用","作业","课程浏览","伦理","反馈","常规","小组作业","说明","学习分析类型","实践","社交","理论")
  for (i, lab) in labs.enumerate() {
    let col=calc.quo(i, 4)
    let row=calc.rem(i, 4)
    rect(P(150 + col*200.0, 670 + row*22.0), P(165 + col*200.0, 682 + row*22.0), fill: cols.at(calc.rem(i, 10)), stroke: none)
    T(P(172 + col*200.0, 676 + row*22.0), text(size: 8pt)[#lab], anchor: "west")
  }
})
