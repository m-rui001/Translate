#import "@preview/cetz:0.5.3": canvas, draw
#canvas({
  import draw: *
  let nd(p, l) = {
    circle(p, radius: 0.25, stroke: 0.7pt + black)
    content(p, text(size: 8pt, l))
  }
  line((0,0), (2,0), mark: (end: "stealth", scale: 0.6))
  line((0,2), (2,2), mark: (end: "straight", scale: 0.6))
  nd((0,0), [1]); nd((2,0), [2])
})
