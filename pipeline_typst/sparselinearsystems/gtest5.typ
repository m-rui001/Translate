#import "@preview/cetz:0.5.3": canvas, draw
#let nd(p, l) = {
  draw.circle(p, radius: 0.16 * 1cm, fill: white, stroke: 0.75pt + black)
  draw.content(p, text(size: 8pt, l))
}
#let gc(body) = canvas({
  import draw: *
  body()
})
#gc(() => {
  nd((0, 0), [1])
  draw.line((0, 0), (2, 0))
})
