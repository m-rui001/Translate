// 图 8.8 基于相异度的多元对应分析（MDS）二维投影：协调者、孤立者、领导者三类。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 14cm, height: 14cm*636/853, margin: 0pt)
#let W=853.0
#let H=636.0
#let u=14.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(14.0, 14.0*H/W)
  let bx0=104.0
  let bx1=843.0
  let by0=14.0
  let by1=510.0
  let xmap(v)=bx0 + (v + 3.6)/21.5*(bx1 - bx0)
  let ymap(v)=by1 - (v + 1.9)/7.0*(by1 - by0)
  rect(P(bx0,by0), P(bx1,by1), stroke: 0.7pt + black)
  // 三个簇的确定性散点
  let gc=rgb(98,201,86)
  let bc=rgb(72,142,197)
  let rc=rgb(223,82,107)
  for k in range(80) {
    let a=calc.rem(k*41, 97)/97.0*6.283
    let rr=0.15 + calc.rem(k*23, 53)/53.0*0.72
    circ(P(xmap(-1.55 + rr*calc.cos(a)), ymap(1.25 + rr*0.9*calc.sin(a))), 0.07, stroke: 0.6pt + gc)
  }
  for k in range(95) {
    let a=calc.rem(k*29, 91)/91.0*6.283
    let rr=0.15 + calc.rem(k*17, 61)/61.0*1.35
    let px=xmap(0.15 + rr*calc.cos(a)*0.85)
    let py=ymap(-0.55 + rr*calc.sin(a)*0.65)
    tri(P(px,py), 0.09, stroke: 0.6pt + bc)
  }
  for k in range(42) {
    let t=calc.rem(k*37, 43)/43.0
    let px=xmap(1.6 + calc.pow(t, 1.5)*16.0)
    let py=ymap(-1.1 + calc.pow(t, 1.3)*5.2 + (calc.rem(k*13, 7) - 3)*0.08)
    plus(P(px,py), 0.09, rc)
  }
  // 三个椭圆
  let ell(cx, cy, rx, ry, rot: 0deg) = {
    let pts=()
    for k in range(48) {
      let a=k/48.0*6.2832
      let xx=rx*calc.cos(a)
      let yy=ry*calc.sin(a)
      let ax=calc.cos(rot)*xx - calc.sin(rot)*yy
      let ay=calc.sin(rot)*xx + calc.cos(rot)*yy
      pts.push(P(xmap(cx + ax), ymap(cy + ay)))
    }
    line(..pts, close: true, stroke: 0.7pt + black)
  }
  ell(-1.55, 1.25, 0.55, 0.55)
  ell(0.05, -0.55, 1.65, 0.95)
  ell(8.6, 1.0, 8.2, 2.7, rot: 32deg)
  // 区域斜体标签
  T(P(xmap(14.2), ymap(4.45)), text(size: 10pt, weight: "bold", style: "italic")[leaders], anchor: "center")
  T(P(xmap(-1.5), ymap(2.45)), text(size: 10pt, weight: "bold", style: "italic")[coordinators], anchor: "center")
  T(P(xmap(0.55), ymap(1.25)), text(size: 10pt, weight: "bold", style: "italic")[isolates], anchor: "center")
  for v in (0,5,10,15) {
    line(P(xmap(v), by1), P(xmap(v), by1 + 10))
    T(P(xmap(v), by1 + 30), text(size: 8.2pt)[#v], anchor: "center")
  }
  for v in (-1,0,1,2,3,4) {
    line(P(bx0 - 10, ymap(v)), P(bx0, ymap(v)))
    T(P(bx0 - 22, ymap(v)), text(size: 8.2pt)[#v], anchor: "east", rot: 90deg)
  }
  T(P((bx0 + bx1)/2, by1 + 100), text(size: 10.5pt)[Component 1], anchor: "center")
  T(P(26, (by0 + by1)/2), text(size: 10.5pt)[Component 2], anchor: "center", rot: 90deg)
})
