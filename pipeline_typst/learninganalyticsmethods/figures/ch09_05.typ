// 图 9.5 九指标在三类别上的直方图网格（3×3）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*687/882, margin: 0pt)
#let W=882.0
#let H=687.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let xs=((3.0,5.0),(1.5,4.5),(1.5,5.0))
  let centers=((3.68,2.28,2.70,3.1,2.0),(4.62,3.72,4.78,4.7,3.6),(4.28,3.02,3.78,4.4,3.0))
  for i in range(3) {
    for j in range(3) {
      let bx0=64.0 + j*274.0
      let bx1=260.0 + j*274.0
      let by0=14.0 + i*226.0
      let by1=200.0 + i*226.0
      rect(P(bx0,by0), P(bx1,by1), stroke: 0.5pt + black)
      let lo=xs.at(i).at(0)
      let hi=xs.at(i).at(1)
      let c=centers.at(i).at(j)
      for k in range(13) {
        let v=lo + (k + 0.5)/13.0*(hi - lo)
        let h=280.0*calc.exp(-calc.pow((v - c)/0.22, 2)) + 5.0
        let hh=calc.min(h, 330.0)/350.0*(by1 - by0 - 8)
        rect(P(bx0 + k/13.0*(bx1 - bx0), by1), P(bx0 + (k + 0.92)/13.0*(bx1 - bx0), by1 - hh), fill: luma(190), stroke: 0.3pt + luma(155))
      }
      let px=bx0 + (c - lo)/(hi - lo)*(bx1 - bx0)
      line(P(px, by0), P(px, by1), stroke: (paint: rgb(0,140,0), thickness: 0.7pt, dash: (2pt,2pt)))
      T(P(bx0, 6 + i*226.0), text(size: 6.6pt)[#lo], anchor: "west")
      T(P(bx1, 6 + i*226.0), text(size: 6.6pt)[#hi], anchor: "east")
    }
  }
})
