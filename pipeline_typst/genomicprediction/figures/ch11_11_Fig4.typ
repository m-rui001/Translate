// 图 11.4：学习率过高对学习过程的影响
#import "../fig_common.typ": *
#let W = 920
#let H = 490
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.line(P(110, 440), P(880, 440), stroke: (paint: black, thickness: 1.8pt))
  poly(P, ((862, 430), (886, 440), (862, 450)), fill: black, stroke: none, close: true)
  draw.line(P(110, 440), P(110, 18), stroke: (paint: black, thickness: 1.8pt))
  poly(P, ((100, 36), (110, 14), (120, 36)), fill: black, stroke: none, close: true)
  draw.content(P(850, 468), text(size: 17pt, "w"), anchor: "center", padding: 0pt)
  draw.content(P(84, 40), text(size: 17pt, "L"), anchor: "center", padding: 0pt)
  // 抛物线
  let w0 = 610
  let pts = range(41).map(i => {
    let w = 180 + i * 16
    (w, 425 - 0.0022 * (w - w0) * (w - w0))
  })
  poly(P, pts, color: rgb("#1f4e9a"), w: 2.4pt)
  // 过大的跳跃路径（振幅发散）
  let p = ((480, 275), (750, 105), (420, 405), (790, 360), (380, 290), (810, 425), (400, 400), (790, 290))
  for i in range(p.len() - 1) {
    draw.line(P(p.at(i).at(0), p.at(i).at(1)), P(p.at(i + 1).at(0), p.at(i + 1).at(1)), stroke: (paint: rgb("#e03a2a"), thickness: 1.6pt))
    draw.circle(P(p.at(i).at(0), p.at(i).at(1)), radius: 5.5 * u, fill: rgb("#e03a2a"), stroke: none)
  }
  draw.circle(P(p.at(7).at(0), p.at(7).at(1)), radius: 5.5 * u, fill: rgb("#e03a2a"), stroke: none)
})
