#import "/figures/la_plot.typ": *
#let W = 400
#let H = 200
#let u = 10cm / 400
#let P(x, y) = (x * u, -y * u)
#set page(width: 10cm, height: 5cm, margin: 0pt)
#context canvas({
  draw.rect((0, 0), (10cm, -5cm), fill: white, stroke: none)
  R(P, 20, 20, 120, 120, fill: PANEL)
  T(P, 200, 60, "Hello ggplot", size: 12pt, weight: "bold")
  T(P, 30, 150, "rotated", size: 10pt, rot: -90deg)
  L(P, 10, 180, 300, 180, stroke: 1pt + INK)
  D(P, u, 250, 100, 5, fill: red)
})
