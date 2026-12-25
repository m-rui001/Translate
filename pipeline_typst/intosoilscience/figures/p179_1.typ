// 图：八面体的球棍模型（中心阳离子，周围六个氧）
// 原图：figures/p179_1.jpg（208×218 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 6.5
#let PW = 208
#let PH = 218
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#let ball(c, r, base, hi) = {
  draw.circle(P(..c), radius: r * u, fill: base, stroke: 0.5pt + base.darken(35%))
  draw.circle(P(c.at(0) - r * 0.28, c.at(1) - r * 0.30), radius: r * 0.55 * u, fill: hi.transparentize(35%), stroke: none)
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let c = (101, 96)
  let verts = ((103, 30), (34, 92), (104, 170), (168, 113), (140, 66), (64, 134))
  for v in verts {
    let mx = (c.at(0) + v.at(0)) / 2
    let my = (c.at(1) + v.at(1)) / 2
    draw.line(P(..c), P(mx, my), stroke: 5pt + rgb(214, 60, 140))
    draw.line(P(mx, my), P(..v), stroke: 5pt + rgb(150, 150, 150))
  }
  for v in verts { ball(v, 21, rgb(196, 196, 196), white) }
  ball(c, 22, rgb(206, 24, 130), rgb(255, 200, 228))
})
