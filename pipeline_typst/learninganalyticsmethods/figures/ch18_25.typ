// 原图：figures/ch18_25.png（711×747px）。SecondGame 一名学生的 ONA 个体网络（蓝带，放大版）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 711
#let H = 747
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 747 / 711 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "SecondGame::samuel o", y: 14, font-px: 13)
  ena-axes(P, 354, 390, 8, 703, 38, 739)
  let s = 711 / 633
  ona-net(P, u, 354, 390, s, W, (
    ("TC", "DR", 0.38, rgb("#4a55c8")), ("TC", "Perf", 0.54, rgb("#4a55c8")),
    ("TC", "Client", 0.34, rgb("#4a55c8")), ("TC", "Data", 0.28, rgb("#4a55c8")),
    ("DR", "Data", 0.38, rgb("#4a55c8")), ("DR", "Perf", 0.22, rgb("#4a55c8")),
    ("Perf", "Client", 0.68, rgb("#4a55c8")), ("Data", "Perf", 0.28, rgb("#4a55c8")),
    ("DR", "Client", 0.24, rgb("#4a55c8")), ("DR", "Collab", 0.14, rgb("#4a55c8")),
  ), ribbon-w: 30.0, core: rgb("#c8c8f0"),
     node-r: (DR: 18.0, TC: 13.0, Client: 7.0, Collab: 6.0, Data: 11.0, Perf: 20.0))
  draw.circle(P(354, 382), radius: 3.8 * u * 1cm, fill: rgb("#2a3ac8"), stroke: none)
})
