// 图 9.4 三个类别的 MAP 概率分布直方图（三面板）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*273/1024, margin: 0pt)
#let W=1024.0
#let H=273.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let centers=(0.30, 0.15, 0.56)
  let heights=(400.0, 260.0, 340.0)
  for p in range(3) {
    let ox=p*337.0
    let bx0=60.0 + ox
    let bx1=310.0 + ox
    let by0=12.0
    let by1=238.0
    rect(P(bx0,by0), P(bx1,by1), stroke: 0.5pt + black)
    let c=centers.at(p)
    for k in range(15) {
      let v=0.02 + k*0.065
      let h=heights.at(p)*calc.exp(-calc.pow((v - c)/0.085, 2)) + 4.0
      let hh=h/heights.at(p)*(by1 - by0 - 12)
      rect(P(bx0 + v/1.04*(bx1 - bx0), by1), P(bx0 + (v + 0.058)/1.04*(bx1 - bx0), by1 - hh), fill: luma(190), stroke: 0.3pt + luma(160))
    }
    rect(P(bx0 + (c - 0.004)/1.04*(bx1 - bx0), by1 - 2), P(bx0 + (c + 0.004)/1.04*(bx1 - bx0), by1 - (by1 - by0 - 4)), fill: rgb(0,150,0), stroke: none)
    for v in (0.0,0.2,0.4,0.6,0.8,1.0) {
      T(P(bx0 + v/1.04*(bx1 - bx0), by1 + 16), text(size: 6.5pt)[#v], anchor: "center")
    }
    for (h,lab) in ((0,"0"),(heights.at(p)/2,""),(heights.at(p),"")) {
      let yy=by1 - h/heights.at(p)*(by1 - by0 - 12)
      T(P(bx0 - 6, yy), text(size: 6.5pt)[#h], anchor: "east")
    }
  }
})
