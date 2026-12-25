// 图 11.2：用于高效误差最小化的最优学习率
#import "../fig_common.typ": *
#let W = 920
#let H = 486
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标系：x 110..880，y 20..440
  draw.line(P(110, 440), P(880, 440), stroke: (paint: black, thickness: 1.8pt))
  poly(P, ((862, 430), (886, 440), (862, 450)), fill: black, stroke: none, close: true)
  draw.line(P(110, 440), P(110, 18), stroke: (paint: black, thickness: 1.8pt))
  poly(P, ((100, 36), (110, 14), (120, 36)), fill: black, stroke: none, close: true)
  draw.content(P(850, 468), text(size: 17pt, "w"), anchor: "center", padding: 0pt)
  draw.content(P(84, 40), text(size: 17pt, "L"), anchor: "center", padding: 0pt)
  // 抛物线 L(w)
  let w0 = 610
  let l0 = 395
  let pts = range(41).map(i => {
    let w = 180 + i * 16
    (w, 425 - 0.0022 * (w - w0) * (w - w0))
  })
  poly(P, pts, color: rgb("#1f4e9a"), w: 2.4pt)
  // 最优学习率点（抛物线最低点）
  draw.circle(P(w0, 395), radius: 6 * u, fill: rgb("#1f4e9a"), stroke: none)
  draw.content(P(w0, 370), text(size: 14pt, "最优学习率"), anchor: "center", padding: 0pt)
  // 阶梯式跳点
  let pts2 = ((200, 405), (310, 345), (410, 405), (500, 420), (560, 398), (600, 396))
  for i in range(pts2.len() - 1) {
    draw.line(P(pts2.at(i).at(0), pts2.at(i).at(1)), P(pts2.at(i + 1).at(0), pts2.at(i + 1).at(1)), stroke: (paint: rgb("#e03a2a"), thickness: 1.4pt, dash: (4pt, 3pt)))
  }
})
