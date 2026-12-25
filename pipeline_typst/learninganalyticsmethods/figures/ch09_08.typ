// 图 9.8 三个潜在剖面的 MAP 概率分布（堆叠阶梯面积）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 12cm, height: 12cm*706/836, margin: 0pt)
#let W=836.0
#let H=706.0
#let u=12.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(12.0, 12.0*H/W)
  let bx0=80.0
  let bx1=782.0
  let by0=36.0
  let by1=640.0
  let bands=((y:210.0,col:rgb(178,198,232)),(y:350.0,col:rgb(242,166,132)),(y:490.0,col:rgb(178,226,168)))
  for (i,b) in bands.enumerate() {
    let pts=()
    pts.push(P(bx0, b.y))
    for k in range(0, 40) {
      let v=(k + 0.5)/40.0
      let h=4.0 + 30.0*calc.pow(calc.max(0.0, calc.min(1.0, (v - 0.46 - i*0.02)/0.54)), 2.2) * 0.85
      pts.push(P(bx0 + k/40.0*(bx1 - bx0), b.y - h))
      pts.push(P(bx0 + (k + 1)/40.0*(bx1 - bx0), b.y - h))
    }
    pts.push(P(bx1, b.y))
    line(..pts, close: true, fill: b.col, stroke: 0.6pt + black)
    T(P(bx0 - 18, b.y), text(size: 8.6pt)[#(i + 1)], anchor: "east")
  }
  for v in (0.0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1.0) {
    let x=bx0 + v*(bx1 - bx0)
    line(P(x, by1), P(x, by1 + 6))
    T(P(x, by1 + 24), text(size: 8.4pt)[#v], anchor: "center")
  }
  T(P((bx0 + bx1)/2, by1 + 55), text(size: 10.5pt)[MAP probabilities], anchor: "center")
  T(P(22, (by0 + by1)/2), text(size: 10.5pt)[Latent profile], anchor: "center", rot: -90deg)
})
