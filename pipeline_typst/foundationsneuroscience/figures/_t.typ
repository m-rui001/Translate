#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10cm, height: 10cm, margin: 0pt)
#context canvas({
  import draw: *
  rect((0,0), (10,10), fill: white, stroke: none)
  draw.bezier((1,1), (1,4), (4,4), (4,1), stroke: 2pt + red)
  draw.bezier((5,1), (7,1), (8,4), (9,1), stroke: 2pt + blue)
  draw.bezier((1,7), (4,7), (1,9), (7,9), stroke: 2pt + green)
})
