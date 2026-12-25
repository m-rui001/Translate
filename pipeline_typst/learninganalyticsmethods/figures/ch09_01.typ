// 图 9.1 14 种协方差结构模型的 BIC 随簇数变化。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*607/797, margin: 0pt)
#let W=797.0
#let H=607.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let bx0=91.0
  let bx1=736.0
  let by0=53.0
  let by1=544.0
  rect(P(bx0,by0), P(bx1,by1), stroke: 0.6pt + black)
  let cols=(rgb(0,114,178),rgb(213,94,0),rgb(0,158,115),rgb(204,121,167),rgb(86,180,233),rgb(230,159,0))
  let models=(("EII",1.0),("VII",2.2),("EEI",3.0),("VEI",4.0),("EVI",5.0),("VVI",6.0),("EEE",7.0),("EEV",8.0),("VEV",9.0),("VVV",10.0))
  for (idx, mm) in models.enumerate() {
    let pts=()
    for k in range(1,10) {
      let v=4900.0 + 28.0*k + idx*22.0 + 110.0*calc.sin(k*0.9 + idx)*calc.exp(-k/6.0)
      pts.push(P(91.0 + (k - 1)/8.0*(736.0 - 91.0), 520.0 - (v - 4450.0)/620.0*(520.0 - 65.0)))
    }
    line(..pts, stroke: 0.65pt + cols.at(calc.rem(idx, 6)))
    for q in pts { circ(q, 0.035, fill: cols.at(calc.rem(idx, 6)), stroke: none) }
  }
  for k in range(1,10) {
    let px=91.0 + (k - 1)/8.0*(736.0 - 91.0)
    line(P(px, by1), P(px, by1 + 8))
    T(P(px, by1 + 24), text(size: 8pt)[#k], anchor: "center")
  }
  for v in (4500,4700,4900,5100) {
    let py=520.0 - (v - 4450.0)/620.0*(520.0 - 65.0)
    line(P(bx0 - 8, py), P(bx0, py))
    T(P(bx0 - 14, py), text(size: 8pt)[#v], anchor: "east")
  }
  T(P((bx0 + bx1)/2, by1 + 48), text(size: 10.5pt)[Number of components], anchor: "center")
  T(P(28, (by0 + by1)/2), text(size: 10.5pt)[BIC], anchor: "center", rot: -90deg)
  // 图例
  let lx=360.0
  let ly=15.0
  rect(P(lx - 190, ly - 3), P(745, ly + 125), fill: white, stroke: 0.5pt + black)
  for (i,mm) in models.enumerate() {
    let col=calc.quo(i, 5)
    let row=calc.rem(i, 5)
    let px=lx - 175 + col*190.0
    let py=ly + 8 + row*23.0
    circ(P(px, py), 0.06, fill: cols.at(calc.rem(i, 6)), stroke: none)
    T(P(px + 12, py), text(size: 7.8pt)[#mm.at(0)], anchor: "west")
  }
})
