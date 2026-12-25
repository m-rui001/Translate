// 图：四面体的球棍模型（中心为硅/阳离子，四角为氧）
// 原图：figures/p178_1.jpg（171×172 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 6
#let PW = 171
#let PH = 172
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
// 绘制带高光的立体球
#let ball(c, r, base, hi) = {
  draw.circle(P(..c), radius: r * u, fill: base, stroke: 0.5pt + base.darken(35%))
  draw.circle(P(c.at(0) - r * 0.28, c.at(1) - r * 0.30), radius: r * 0.55 * u, fill: hi.transparentize(35%), stroke: none)
}
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let c = (66, 90)
  let verts = ((73, 30), (24, 100), (139, 113), (53, 140))
  for v in verts {
    // 键（灰色外段 + 品红内段）
    let mx = (c.at(0) + v.at(0)) / 2
    let my = (c.at(1) + v.at(1)) / 2
    draw.line(P(..c), P(mx, my), stroke: 4.5pt + rgb(214, 60, 140))
    draw.line(P(mx, my), P(..v), stroke: 4.5pt + rgb(150, 150, 150))
  }
  for v in verts { ball(v, 20, rgb(196, 196, 196), white) }
  ball(c, 21, rgb(206, 24, 130), rgb(255, 200, 228))
})
