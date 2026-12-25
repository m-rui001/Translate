#import "@preview/cetz:0.5.3"
#set page(width: 16cm, height: 4.978cm, margin: 0pt)
#cetz.canvas({
  import cetz.draw: *
  let U = 0.008889cm
  let P(x, y) = (x * U, (560 - y) * U)
  let lw(px) = px * U
  rect(P(0,0), P(1800,560), fill: red, stroke: none)
  line(P(45,45), P(45,520), stroke: (paint: blue, thickness: lw(0.6)))
})
