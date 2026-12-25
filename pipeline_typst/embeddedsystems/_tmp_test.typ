#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8cm, height: 5cm, margin: 0pt)
#canvas({
  draw.rect((0pt, 0pt), (8cm, -5cm), fill: white, stroke: none)
  draw.rect((1cm, -1cm), (3cm, -2cm), fill: white, stroke: (paint: black, thickness: 0.8pt))
  draw.line((3.5cm, -1.5cm), (6cm, -1.5cm), stroke: (paint: blue, thickness: 0.8pt), mark: (end: "stealth", scale: 0.55, fill: blue))
  draw.circle((1.5cm, -3.5cm), radius: 0.8cm, fill: white, stroke: (paint: black, thickness: 0.8pt))
})
