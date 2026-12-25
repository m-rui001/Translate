// 图 9.2：超平面 1 + 2 X1 + 3 X2 = 0 的正负区域
#import "../fig_common.typ": *
#let W = 1381
#let H = 1340
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：x 210..1345，y 5..1100；x∈[-1.6,1.6]，y∈[-1.65,1.65]
  draw.line(P(210, 5), P(1345, 5), P(1345, 1100), P(210, 1100), close: true, stroke: (paint: black, thickness: 1.4pt))
  let xmap(v) = 210 + (v + 1.6) / 3.2 * (1345 - 210)
  let ymap(v) = 1100 - (v + 1.65) / 3.3 * (1100 - 5)
  // 刻度与标签
  for t in (-1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5) {
    let xx = xmap(t)
    draw.line(P(xx, 1100), P(xx, 1122), stroke: 1pt)
    draw.content(P(xx, 1152), text(font: sans-font, size: 15pt, str(t)), anchor: "center", padding: 0pt)
    let yy = ymap(t)
    draw.line(P(210, yy), P(188, yy), stroke: 1pt)
    draw.content(P(158, yy), text(font: sans-font, size: 15pt, rotate(-90deg, reflow: true, str(t))), anchor: "center", padding: 0pt)
  }
  draw.content(P(785, 1235), [X#sub[1]], anchor: "center", padding: 0pt)
  draw.content(P(55, 550), [X#sub[2]], anchor: "center", padding: 0pt)
  // 网格点：红色方块（1+2X1+3X2<0）与蓝色三角（>0）
  for i in range(16) {
    let xv = -1.5 + i * 0.2
    for j in range(16) {
      let yv = -1.5 + j * 0.2
      let px = xmap(xv)
      let py = ymap(yv)
      if 1 + 2 * xv + 3 * yv < 0 {
        draw.rect(P(px - 20, py - 20), P(px + 20, py + 20), fill: rgb("#f05a50"), stroke: none, radius: 0.05)
      } else {
        poly(P, ((px, py - 24), (px + 22, py + 20), (px - 22, py + 20)), fill: rgb("#6aa3d8"), stroke: none, close: true)
      }
    }
  }
  // 超平面直线 1+2x+3y=0：x=-1.6→y=0.733，x=1.6→y=-1.4
  draw.line(P(xmap(-1.6), ymap(0.733)), P(xmap(1.6), ymap(-1.4)), stroke: (paint: black, thickness: 2.6pt))
})
