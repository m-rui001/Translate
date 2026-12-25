// ============================================================
// 图 33-8：曲面片上的顶点、边与黄色采样方向（849×467 像素）
// 灰色曲面带黑色轮廓，蓝/灰色顶点由蓝虚线相连，黄色箭头表示方向。
// ============================================================
#set page(width: 849pt, height: 467pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(205, 205, 205)
#let yellow = rgb(230, 205, 70)
#let blue = rgb(70, 110, 180)
#let dblue = rgb(80, 120, 170)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 467), fill: white, stroke: none)

  // 曲面片（两条贝塞尔曲线构成）
  draw.bezier(P(120, 330), P(330, 130), P(80, 210), P(360, 190), stroke: 1.6pt + black)
  draw.bezier(P(120, 330), P(330, 130), P(180, 400), P(400, 300), stroke: 1.6pt + black)
  // 曲面填充（多边形近似）
  let pts = ()
  for k in range(21) {
    let t = k / 20
    let x = 120 + (330 - 120) * t
    let y = 330 + (130 - 330) * t + 40 * calc.sin(t * 3.14)
    pts.push((x, -y))
  }
  for k in range(19, -1, step: -1) {
    let t = k / 20
    let x = 120 + (330 - 120) * t + 55 * calc.sin(t * 3.14)
    let y = 330 + (130 - 330) * t + 125 * calc.sin(t * 3.14)
    pts.push((x, -y))
  }
  draw.line(..pts, close: true, fill: gray, stroke: none)

  // 顶点
  let V = ((390, 50), (660, 115), (720, 230), (250, 340), (565, 300))
  // 虚线边（网格三角剖分）
  for (a, b) in ((0, 1), (1, 2), (1, 3), (1, 4), (3, 4), (2, 4), (0, 3), (0, 4)) {
    draw.line(P(V.at(a).at(0), V.at(a).at(1)), P(V.at(b).at(0), V.at(b).at(1)),
      stroke: (paint: dblue, thickness: 1.1pt, dash: "dashed"))
  }
  // 高亮点（绿色）与黄箭头
  draw.circle(P(450, 215), radius: 6, fill: rgb(120, 190, 60), stroke: none)
  draw.line(P(450, 215), P(600, 70), stroke: 2pt + yellow, mark: (end: "stealth", scale: 0.6, fill: yellow))
  draw.line(P(450, 215), P(640, 190), stroke: 2pt + yellow, mark: (end: "stealth", scale: 0.6, fill: yellow))
  // 顶点圆点
  for (x, y) in V {
    draw.circle(P(x, y), radius: 6, fill: rgb(90, 100, 140), stroke: 1pt + rgb(50, 60, 90))
  }
  draw.line(P(14, 448), P(836, 448), stroke: 4pt + rgb(0, 71, 49))
})
