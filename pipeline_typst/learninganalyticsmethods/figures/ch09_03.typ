// 图 9.3 潜在剖面分析三类别在三个行为投入指标上的均值剖面。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 13cm, height: 13cm*558/719, margin: 0pt)
#let W=719.0
#let H=558.0
#let u=13.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(13.0, 13.0*H/W)
  let bx0=55.0
  let bx1=710.0
  let by0=10.0
  let by1=494.0
  let xpos=(125.0, 362.0, 600.0)
  let ymap(v)=by1 - (v - 1.5)/(5.0 - 1.5)*(by1 - by0)
  for g in (2.0,2.5,3.0,3.5,4.0,4.5,5.0) {
    line(P(bx0, ymap(g)), P(bx1, ymap(g)), stroke: 0.35pt + luma(215))
  }
  let profs=(
    (col:rgb(72,142,197), mark:"o", vals:(3.68,2.28,2.70,1.55,2.95,2.05,2.70,3.10,2.85), err:(0.22,0.15,0.32,0.10,0.15,0.12,0.18,0.18,0.16)),
    (col:rgb(223,82,107), mark:"tri", vals:(4.62,3.72,4.78,4.72,3.60,4.62,4.42,3.58,4.18), err:(0.20,0.18,0.16,0.16,0.18,0.16,0.20,0.16,0.15)),
    (col:rgb(98,201,86), mark:"sq", vals:(4.28,3.02,3.78,4.46,2.98,3.82,4.00,3.46,3.62), err:(0.16,0.14,0.18,0.14,0.14,0.18,0.16,0.16,0.15)),
  )
  // 三类别分别绘制：每个类别在三个指标上的均值折线
  for pr in profs {
    let pts=()
    for (i,x) in xpos.enumerate() {
      let y=ymap(pr.vals.at(i*3 + 0))
      pts.push(P(x, y))
    }
    line(..pts, stroke: 1.1pt + pr.col)
    for (i,x) in xpos.enumerate() {
      let v=pr.vals.at(i*3 + 0)
      let y=ymap(v)
      let e=pr.err.at(i*3 + 0)
      line(P(x, ymap(v - e)), P(x, ymap(v + e)), stroke: 1pt + pr.col)
      line(P(x - 8, ymap(v + e)), P(x + 8, ymap(v + e)), stroke: 1pt + pr.col)
      line(P(x - 8, ymap(v - e)), P(x + 8, ymap(v - e)), stroke: 1pt + pr.col)
      if pr.mark == "o" { circ(P(x,y), 0.07, fill: pr.col, stroke: none) }
      else if pr.mark == "tri" { tri(P(x,y), 0.075, fill: pr.col, stroke: none) }
      else { rect(P(x - 0.07, y + 0.07), P(x + 0.07, y - 0.07), fill: pr.col, stroke: none) }
    }
  }
  for (i,lab) in ("BehEngmnt","CognEngmnt","EmotEngmnt").enumerate() {
    T(P(xpos.at(i), by1 + 34), text(size: 8.6pt)[#lab], anchor: "center")
  }
  for v in (2.0,2.5,3.0,3.5,4.0,4.5,5.0) {
    T(P(bx0 - 8, ymap(v)), text(size: 8pt)[#v], anchor: "east")
  }
  T(P(18, (by0 + by1)/2), text(size: 10.5pt)[Latent profiles means], anchor: "center", rot: -90deg)
})
