// 图 9.5：点到超平面的距离示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 1447
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三维坐标轴
  let ox = 690
  let oy = 1130
  draw.line(P(ox, oy), P(1330, 870), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(ox, oy), P(100, 1230), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(ox, oy), P(730, 560), stroke: (paint: black, thickness: 1.4pt))
  // 超平面（灰色平行四边形）
  poly(P, ((350, 430), (1230, 300), (1180, 990), (280, 930)), fill: rgb("#b0b0b0"), stroke: rgb("#6a6a6a"), w: 1.4pt, close: true)
  // 平面上的点 x_i
  draw.circle(P(780, 720), radius: 12 * u, fill: black, stroke: none)
  draw.content(P(850, 705), text(size: 18pt, "x_i"), anchor: "west", padding: 0pt)
  // 平面外的点 x
  draw.circle(P(1010, 1140), radius: 12 * u, fill: black, stroke: none)
  draw.content(P(1060, 1165), text(size: 18pt, "x"), anchor: "west", padding: 0pt)
  // 距离箭头（x → x_i）
  draw.line(P(1000, 1120), P(790, 745), stroke: (paint: black, thickness: 1.6pt, dash: (6pt, 4pt)))
  draw.content(P(850, 900), text(size: 16pt, "x"), anchor: "center", padding: 0pt)
  // 法向量箭头（垂直于平面）
  draw.line(P(610, 680), P(590, 390), stroke: (paint: black, thickness: 1.8pt))
  poly(P, ((580, 415), (590, 380), (602, 412)), fill: black, stroke: none, close: true)
  draw.content(P(545, 470), text(size: 16pt, "β"), anchor: "center", padding: 0pt)
  // 超平面方程标题
  draw.content(P(520, 210), text(size: 17pt, "β_0 + β_1 x_1 + β_2 x_2 = 0"), anchor: "center", padding: 0pt)
  // 坐标轴标签
  draw.content(P(1320, 830), text(size: 16pt, "x_1"), anchor: "center", padding: 0pt)
  draw.content(P(70, 1260), text(size: 16pt, "x_2"), anchor: "center", padding: 0pt)
  draw.content(P(745, 520), text(size: 16pt, "x_3"), anchor: "center", padding: 0pt)
})
