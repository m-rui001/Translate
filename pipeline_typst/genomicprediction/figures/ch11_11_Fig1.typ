// 图 11.1：线性可分与非线性可分模式示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 513
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rect(P, 4, 4, 690, 508, fill: white, stroke: black, w: 2pt)
  rect(P, 695, 4, 1377, 508, fill: white, stroke: black, w: 2pt)
  draw.content(P(347, 480), text(size: 20pt, "a) 线性可分"), anchor: "center", padding: 0pt)
  draw.content(P(1036, 480), text(size: 20pt, "b) 非线性可分"), anchor: "center", padding: 0pt)
  // 面板 a：叉号在左下，圆在右上，一条直线分开
  let cross(cx, cy) = {
    ln(P, cx - 14, cy - 14, cx + 14, cy + 14, color: rgb("#d93a2a"), w: 2.4pt)
    ln(P, cx - 14, cy + 14, cx + 14, cy - 14, color: rgb("#d93a2a"), w: 2.4pt)
  }
  let circ(cx, cy) = draw.circle(P(cx, cy), radius: 15 * u, fill: none, stroke: (paint: rgb("#2f6fd0"), thickness: 2.4pt))
  for (x, y) in ((95, 340), (160, 285), (245, 400), (310, 330), (190, 420), (110, 440), (280, 245), (360, 405), (140, 195), (400, 300), (80, 260), (240, 180)) { cross(x, y) }
  for (x, y) in ((500, 120), (560, 180), (620, 110), (470, 210), (545, 250), (610, 290), (520, 330), (450, 300), (640, 210), (580, 360), (420, 150), (645, 130)) { circ(x, y) }
  draw.line(P(380, 420), P(650, 90), stroke: (paint: black, thickness: 2pt))
  // 面板 b：同心圆分布
  for (x, y) in ((900, 160), (1010, 205), (900, 300), (1080, 280), (970, 340), (1050, 340)) { circ(x, y) }
  for (x, y) in ((940, 250), (1000, 250), (960, 290), (1030, 240), (900, 240), (1010, 310), (960, 180)) { cross(x, y) }
})
