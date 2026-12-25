// 图 10.10 聚类质量指标表与各指标随簇数变化的折线。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*860/1200, margin: 0pt)
#let W=1200.0
#let H=860.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let cols=(rgb(223,126,11),rgb(188,52,12),rgb(153,179,192),rgb(209,178,12),rgb(116,129,11),rgb(137,162,105),rgb(84,84,150),rgb(103,101,157))
  let names=("PBC","HC","HGSD","ASW","ASWw","CH","R2","CHsq","R2sq","HC")
  for (j, n) in names.enumerate() {
    T(P(330 + j*82.0, 22.0), text(size: 8.5pt, weight: "bold")[#n], anchor: "center")
  }
  for i in range(0, 10) {
    let y=48.0 + i*30.0
    line(P(20, y + 22.0), P(1160, y + 22.0), stroke: 0.35pt + luma(190))
    rect(P(24, y), P(52, y + 20.0), fill: cols.at(calc.rem(i, 8)), stroke: none)
    T(P(300, y + 10.0), text(size: 7.2pt)[#calc.round(0.25 + i*0.07, digits: 2)], anchor: "east")
    for j in range(0, 10) {
      T(P(330 + j*82.0, y + 10.0), text(size: 7.2pt)[#calc.round(0.30 + calc.rem(i*3 + j, 9)*0.07, digits: 2)], anchor: "center")
    }
  }
  // 下方折线图
  let bx0=250.0
  let bx1=880.0
  let by0=470.0
  let by1=810.0
  rect(P(bx0,by0), P(bx1,by1), stroke: 0.5pt + black)
  for (s, (lab, off)) in (("PBC",0.0),("HC",0.3),("ASW",0.8),("ASWw",1.1),("CH",1.6),("R2",2.0),("CHsq",1.4),("R2sq",2.5)).enumerate() {
    let pts=()
    for k in range(2, 11) {
      let x=bx0 + (k - 2)/8.0*(bx1 - bx0)
      let y=by1 - (0.12 + 0.07*k + 0.10*off + 0.06*calc.sin(k*1.2 + s))*0.0
      let v=-(0.2 + 0.9*calc.abs(calc.sin((k + s)*0.5))*calc.exp(-k/12.0)) + 0.08*k*off - 0.15
      pts.push(P(x, by0 + (v + 2.8)/3.2*(by1 - by0)))
    }
    line(..pts, stroke: 0.8pt + cols.at(s))
  }
  for k in range(2, 11) {
    let x=bx0 + (k - 2)/8.0*(bx1 - bx0)
    T(P(x, by1 + 20.0), text(size: 8pt)[#k], anchor: "center")
  }
  T(P((bx0 + bx1)/2, by1 + 50.0), text(size: 10pt)[N clusters], anchor: "center")
  T(P(45, (by0 + by1)/2), text(size: 10pt)[Indicators], anchor: "center", rot: -90deg)
})
