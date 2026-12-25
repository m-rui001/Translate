// 图 8.2 肘部图：K 均值++ 初始化时 K 与 TWCSS 的关系。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 15cm, height: 15cm*957/1349, margin: 0pt)
#let W=1349.0
#let H=957.0
#let u=15.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(15.0, 15.0*H/W)
  let bx0=229.0
  let bx1=1164.0
  let by0=16.0
  let by1=765.0
  line(P(bx0,by0), P(bx1,by0)); line(P(bx0,by1), P(bx1,by1)); line(P(bx0,by0), P(bx0,by1)); line(P(bx1,by0), P(bx1,by1))
  let yvals=(500.0,1000.0,2000.0,3000.0)
  let ypix=(690.0,550.0,280.0,55.0)
  for (v,py) in yvals.zip(ypix) {
    line(P(bx0 - 14,py), P(bx0,py))
    T(P(bx0 - 22, py), text(size: 8.5pt)[#v], anchor: "east")
  }
  let vals=(3325.0,1875.0,1415.0,905.0,758.0,613.0,589.0,478.0,425.0,402.0)
  let ymap(v) = {
    // 按刻度分段线性（对数式轴）
    if v >= 2000 { 280.0 + (3000.0 - v)/(3000.0 - 2000.0)*(280.0 - 55.0) }
    else if v >= 1000 { 550.0 + (2000.0 - v)/(2000.0 - 1000.0)*(550.0 - 280.0) }
    else { 690.0 + (1000.0 - v)/(1000.0 - 500.0)*(690.0 - 550.0) }
  }
  let pts=()
  for k in range(10) {
    let px=bx0 + k/9.0*(bx1 - bx0)
    let py=ymap(vals.at(k))
    pts.push(P(px,py))
  }
  line(..pts, stroke: 0.9pt + black)
  for p in pts { circle(p, radius: 0.07, fill: black, stroke: none) }
  for k in (2,4,6,8,10) {
    let px=bx0 + (k - 1)/9.0*(bx1 - bx0)
    line(P(px,by1), P(px,by1 + 14))
    T(P(px,by1 + 42), text(size: 8.8pt)[#k], anchor: "center")
  }
  T(P((bx0 + bx1)/2, by1 + 92), text(size: 10pt)[K], anchor: "center")
  T(P(78, 400), text(size: 10pt)[Total Within-Cluster Sum-of-Squares], anchor: "center", rot: -90deg)
})
