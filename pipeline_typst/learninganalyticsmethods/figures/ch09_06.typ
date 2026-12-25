// 图 9.6 三类别潜在剖面均值折线（带误差棒与置信区间）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_hug_l3_fig.typ": *
#set page(width: 12cm, height: 12cm*562/726, margin: 0pt)
#let W=726.0
#let H=562.0
#let u=12.0/W
#let P(x,y)=(x*u,-y*u)
#context canvas({
  import draw: *
  bg(12.0, 12.0*H/W)
  let bx0=52.0
  let bx1=712.0
  let by0=48.0
  let by1=492.0
  let xp=(164.0, 374.0, 596.0)
  let ymap(v)=by1 - (v - 1.5)/3.6*(by1 - by0)
  for g in (2.0,2.5,3.0,3.5,4.0,4.5,5.0) { line(P(bx0, ymap(g)), P(bx1, ymap(g)), stroke: 0.35pt + luma(220)) }
  let series=(
    (col:rgb(72,142,197), vals:(3.72,2.30,2.72), err:(0.26,0.22,0.36), mark:"o"),
    (col:rgb(223,82,107), vals:(4.62,3.72,4.78), err:(0.24,0.22,0.26), mark:"tri"),
    (col:rgb(98,201,86), vals:(4.28,3.02,3.78), err:(0.16,0.18,0.20), mark:"sq"),
  )
  for s in series {
    let pts=()
    for (i,x) in xp.enumerate() { pts.push(P(x, ymap(s.vals.at(i)))) }
    line(..pts, stroke: 1.0pt + s.col)
    for (i,x) in xp.enumerate() {
      let v=s.vals.at(i)
      let e=s.err.at(i)
      line(P(x, ymap(v - e)), P(x, ymap(v + e)), stroke: 1pt + s.col)
      line(P(x - 9, ymap(v + e)), P(x + 9, ymap(v + e)), stroke: 1pt + s.col)
      line(P(x - 9, ymap(v - e)), P(x + 9, ymap(v - e)), stroke: 1pt + s.col)
      if s.mark == "o" { circ(P(x, ymap(v)), 0.06, fill: s.col, stroke: none) }
      else if s.mark == "tri" { tri(P(x, ymap(v)), 0.07, fill: s.col, stroke: none) }
      else { rect(P(x - 0.065, ymap(v) + 0.065), P(x + 0.065, ymap(v) - 0.065), fill: s.col, stroke: none) }
    }
  }
  for (i,lab) in ("BehEngmnt","CognEngmnt","EmotEngmnt").enumerate() {
    T(P(xp.at(i), by1 + 28), text(size: 8.6pt)[#lab], anchor: "center")
  }
  for v in (2.0,3.0,4.0,5.0) { T(P(bx0 - 8, ymap(v)), text(size: 8pt)[#v], anchor: "east") }
  T(P(18, (by0 + by1)/2), text(size: 10pt)[Latent profiles means], anchor: "center", rot: -90deg)
  // 顶图例
  T(P(230, 18), text(size: 10pt)[Profile], anchor: "east")
  for (i,s) in series.enumerate() {
    let x=260.0 + i*62.0
    line(P(x, 18), P(x + 18, 18), stroke: 0.9pt + s.col)
    if s.mark == "o" { circ(P(x + 9, 18), 0.055, fill: s.col, stroke: none) }
    else if s.mark == "tri" { tri(P(x + 9, 18), 0.06, fill: s.col, stroke: none) }
    else { rect(P(x + 4, 18.5), P(x + 14, 17.5), fill: s.col, stroke: none) }
    T(P(x + 24, 18), text(size: 9pt)[#(i + 1)], anchor: "west")
  }
})
