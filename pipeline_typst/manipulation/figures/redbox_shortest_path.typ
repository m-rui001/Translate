// =====================================================================
// redbox_shortest_path —— 红色菱形障碍物下的最短绕行路径
// 原图：pipeline_typst/manipulation/figures/redbox_shortest_path.png（1148×1122 px）
// 绿色圆 = 起点，蓝色圆 = 终点，蓝色折线沿菱形右侧顶点绕行。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 1148
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 1122 * u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(1148, 1122), fill: white, stroke: none)

  // 红色菱形障碍物
  let red = rgb("#f00000")
  draw.line(P(575, 343), P(800, 560), P(575, 785), P(354, 560), close: true, fill: red, stroke: red)
  draw.line(P(354, 560), P(575, 343), stroke: red)

  // 路径顶点（蓝色折线）
  let path = (
    (575, 119), (617, 208), (665, 290), (712, 374), (753, 462),
    (799, 559), (756, 655), (712, 748), (668, 862), (650, 930),
    (632, 1002),
  )
  let blue = rgb("#1a3fd0")
  for i in range(path.len() - 1) {
    let a = path.at(i)
    let b = path.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: blue, thickness: 0.8pt))
  }
  // 路径上的小方块路标（首尾除外）
  for i in range(1, path.len() - 1) {
    let pt = path.at(i)
    draw.rect(P(pt.at(0) - 6, pt.at(1) - 6), P(pt.at(0) + 6, pt.at(1) + 6), fill: blue, stroke: none)
  }

  // 起点（绿）与终点（蓝）
  draw.circle(P(575, 119), radius: 18 * u * 1cm, fill: rgb("#00c800"), stroke: none)
  draw.circle(P(632, 1002), radius: 18 * u * 1cm, fill: blue, stroke: none)
})
