// 图 8.6 不同聚类算法的平均轮廓宽度 ASW 随簇数 K 的变化。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*604/816, margin: 0pt)
#let W=816.0
#let H=604.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let bx0=124.0
  let bx1=807.0
  let by0=8.0
  let by1=481.0
  let xv(k)=bx0 + (k - 1)/9.0*(bx1 - bx0)
  let yv(v)=by1 - (v - 0.15)/(0.68 - 0.15)*(by1 - by0)
  let series=(
    (name:"kmeans", col:black, dash:none, mark:"o", vals:(0.65,0.50,0.49,0.48,0.48,0.45,0.43,0.41,0.38)),
    (name:"kmedoids_euclidean", col:rgb(223,82,107), dash:(4pt,3pt), mark:"tri", vals:(0.31,0.47,0.43,0.44,0.42,0.35,0.35,0.36,0.37)),
    (name:"kmedoids_manhattan", col:rgb(98,201,86), dash:(1pt,2pt), mark:"plus", vals:(0.60,0.42,0.43,0.44,0.44,0.38,0.38,0.38,0.39)),
    (name:"kmedoids_minkowski3", col:rgb(72,142,197), dash:(5pt,2pt,1pt,2pt), mark:"x", vals:(0.34,0.46,0.47,0.45,0.42,0.35,0.35,0.36,0.37)),
    (name:"kmedoids_gower", col:rgb(111,209,210), dash:(4pt,3pt), mark:"diamond", vals:(0.19,0.20,0.24,0.21,0.22,0.22,0.23,0.23,0.24)),
    (name:"hc_euclidean_ward", col:rgb(184,33,156), dash:none, mark:"invtri", vals:(0.65,0.47,0.47,0.48,0.48,0.49,0.48,0.43,0.42)),
  )
  for s in series {
    let pts=()
    for (i,v) in s.vals.enumerate() { pts.push(P(xv(i + 2), yv(v))) }
    if s.dash == none { line(..pts, stroke: 0.8pt + s.col) }
    else { for j in range(pts.len() - 1) { line(pts.at(j), pts.at(j + 1), stroke: (paint: s.col, thickness: 0.8pt, dash: s.dash)) } }
    for (i,q) in pts.enumerate() {
      if s.mark == "o" { circ(q, 0.09, stroke: 0.7pt + s.col) }
      else if s.mark == "tri" { tri(q, 0.09, stroke: 0.7pt + s.col) }
      else if s.mark == "plus" { plus(q, 0.09, s.col) }
      else if s.mark == "x" { cross(q, 0.085, s.col) }
      else if s.mark == "diamond" { diamond(q, 0.09, stroke: 0.7pt + s.col) }
      else { invtri(q, 0.09, stroke: 0.7pt + s.col) }
    }
  }
  line(P(bx0,by0), P(bx1,by0)); line(P(bx0,by1), P(bx1,by1)); line(P(bx0,by0), P(bx0,by1)); line(P(bx1,by0), P(bx1,by1))
  for k in range(2, 11) {
    line(P(xv(k), by1), P(xv(k), by1 + 10))
    T(P(xv(k), by1 + 30), text(size: 9pt)[#k], anchor: "center")
  }
  for v in (0.2,0.3,0.4,0.5,0.6) {
    line(P(bx0 - 10, yv(v)), P(bx0, yv(v)))
    T(P(bx0 - 20, yv(v)), text(size: 8.6pt)[#v], anchor: "east")
  }
  T(P((bx0 + bx1)/2, by1 + 72), text(size: 11pt)[K], anchor: "center")
  T(P(30, (by0 + by1)/2), text(size: 11pt)[ASW], anchor: "center", rot: -90deg)
  // 图例
  let lx=350.0
  let ly=35.0
  rect(P(lx - 20, ly - 18), P(bx1 - 30, ly + 128), stroke: 0.6pt + black, fill: white)
  for (i,s) in series.enumerate() {
    let col=calc.rem(i, 2)
    let row=calc.quo(i, 2)
    let px=lx + col*235.0
    let py=ly + row*36.0
    if s.mark == "o" { circ(P(px,py), 0.075, stroke: 0.7pt + s.col) }
    else if s.mark == "tri" { tri(P(px,py), 0.075, stroke: 0.7pt + s.col) }
    else if s.mark == "plus" { plus(P(px,py), 0.075, s.col) }
    else if s.mark == "x" { cross(P(px,py), 0.07, s.col) }
    else if s.mark == "diamond" { diamond(P(px,py), 0.075, stroke: 0.7pt + s.col) }
    else { invtri(P(px,py), 0.075, stroke: 0.7pt + s.col) }
    T(P(px + 14, py), text(size: 7.8pt)[#s.name], anchor: "west")
  }
})
