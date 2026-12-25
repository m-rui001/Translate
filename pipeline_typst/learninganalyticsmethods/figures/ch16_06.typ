// 原图：figures/ch16_06.png（430×431px）。简化版 Replies 数据集上 Infomap 社区之间的链接网络。
// 18 个金黄色编号节点 + 中央黑色小枢纽；浅灰细线表示社区间链接，节点大小与位置按原图量取。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 430
#let H = 431
#let u = 11.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 11cm, height: 11 * 431 / 430 * 1cm, margin: 0pt, fill: white)

#let GOLD = rgb("#E8A317")
// 节点：(x, y, 标签)
#let nodes = (
  (25, 20, "6"), (175, 65, "19"), (270, 45, "16"), (360, 47, "10"),
  (130, 112, "14"), (175, 120, "18"), (232, 135, "15"), (280, 108, "17"),
  (148, 162, "5"), (315, 152, "13"), (50, 208, "3"), (190, 188, "11"),
  (252, 180, "7"), (145, 225, "9"), (232, 230, "12"), (325, 305, "4"),
  (225, 385, "2"), (405, 405, "8"),
)
#let hub = (197, 160)
// 边：中心到各节点 + 原图可见的社区间连线
#let edges = (
  (hub.at(0), hub.at(1), 25, 20), (hub.at(0), hub.at(1), 175, 65), (hub.at(0), hub.at(1), 270, 45),
  (hub.at(0), hub.at(1), 360, 47), (hub.at(0), hub.at(1), 130, 112), (hub.at(0), hub.at(1), 175, 120),
  (hub.at(0), hub.at(1), 232, 135), (hub.at(0), hub.at(1), 280, 108), (hub.at(0), hub.at(1), 148, 162),
  (hub.at(0), hub.at(1), 315, 152), (hub.at(0), hub.at(1), 50, 208), (hub.at(0), hub.at(1), 190, 188),
  (hub.at(0), hub.at(1), 252, 180), (hub.at(0), hub.at(1), 145, 225), (hub.at(0), hub.at(1), 232, 230),
  (hub.at(0), hub.at(1), 325, 305), (hub.at(0), hub.at(1), 225, 385), (hub.at(0), hub.at(1), 405, 405),
  // 跨社区连线
  (270, 45, 360, 47), (360, 47, 315, 152), (360, 47, 280, 108), (280, 108, 232, 135),
  (232, 135, 270, 45), (232, 135, 252, 180), (252, 180, 232, 230), (232, 230, 225, 385),
  (232, 230, 325, 305), (325, 305, 405, 405), (252, 180, 315, 152), (232, 135, 190, 188),
  (175, 120, 190, 188), (148, 162, 145, 225), (148, 162, 190, 188), (130, 112, 175, 120),
)

#context canvas({
  BG(P, W, H)
  for e in edges {
    draw.line(P(e.at(0), e.at(1)), P(e.at(2), e.at(3)), stroke: 0.7pt + rgb("#b0b0b0"))
  }
  // 中心黑色小枢纽
  draw.circle(P(hub.at(0), hub.at(1)), radius: 4 * u * 1cm, fill: rgb("#333333"), stroke: none)
  // 金黄色节点
  for n in nodes {
    let (x, y, lab) = n
    draw.circle(P(x, y), radius: 14 * u * 1cm, fill: GOLD, stroke: 0.9pt + rgb("#2b2b2b"))
    draw.content(P(x, y), text(font: "Arial", size: 8pt, fill: rgb("#111111"))[#lab], padding: 0pt)
  }
})
