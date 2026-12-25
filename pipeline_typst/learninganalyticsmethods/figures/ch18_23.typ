// 原图：figures/ch18_23.png（645×677px）。SecondGame 一名学生的 ONA 个体网络（蓝带）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 645
#let H = 677
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 677 / 645 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "SecondGame::samuel o", y: 14, font-px: 13)
  ena-axes(P, 322, 354, 8, 637, 38, 669)
  let s = 645 / 633
  ona-net(P, u, 322, 354, s, W, (
    ("TC", "DR", 0.38, rgb("#4a55c8")), ("TC", "Perf", 0.46, rgb("#4a55c8")),
    ("TC", "Client", 0.28, rgb("#4a55c8")), ("TC", "Data", 0.25, rgb("#4a55c8")),
    ("DR", "Data", 0.32, rgb("#4a55c8")), ("DR", "Perf", 0.20, rgb("#4a55c8")),
    ("Perf", "Client", 0.55, rgb("#4a55c8")), ("Data", "Perf", 0.25, rgb("#4a55c8")),
    ("DR", "Client", 0.20, rgb("#4a55c8")), ("DR", "Collab", 0.12, rgb("#4a55c8")),
  ), ribbon-w: 26.0, core: rgb("#c8c8f0"),
     node-r: (DR: 15.0, TC: 11.0, Client: 6.0, Collab: 5.0, Data: 9.0, Perf: 17.0))
  draw.circle(P(322, 347), radius: 3.4 * u * 1cm, fill: rgb("#2a3ac8"), stroke: none)
})
