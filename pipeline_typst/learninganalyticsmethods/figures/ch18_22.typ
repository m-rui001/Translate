// 原图：figures/ch18_22.png（584×613px）。FirstGame 一名学生的 ONA 个体网络（红带）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 584
#let H = 613
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 613 / 584 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "FirstGame::steven z", y: 14, font-px: 13)
  ena-axes(P, 292, 320, 8, 576, 38, 605)
  let s = 584 / 633
  ona-net(P, u, 292, 320, s, W, (
    ("TC", "Perf", 0.30, rgb("#e85060")), ("TC", "Client", 0.35, rgb("#e85060")),
    ("DR", "Data", 0.68, rgb("#e85060")), ("DR", "Perf", 0.22, rgb("#e85060")),
    ("Data", "Client", 0.40, rgb("#e85060")), ("Perf", "Client", 0.48, rgb("#e85060")),
    ("Perf", "Collab", 0.18, rgb("#e85060")), ("TC", "Data", 0.18, rgb("#e85060")),
    ("DR", "Client", 0.15, rgb("#e85060")),
  ), ribbon-w: 24.0, node-r: (DR: 14.0, TC: 16.0, Client: 6.0, Collab: 5.0, Data: 15.0, Perf: 13.0))
  // 个体 ENA 点（红色小点，位于轴交点下方）
  draw.circle(P(292, 333), radius: 3.4 * u * 1cm, fill: rgb("#d62728"), stroke: none)
})
