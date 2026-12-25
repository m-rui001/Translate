// 原图：figures/ch18_10.png（829×545px）。SecondGame 一名学生的 ENA 网络及其对应 ENA 点（蓝）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 829
#let H = 545
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 545 / 829 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "Individual network: SecondGame.samuel o")
  ena-axes(P, 414, 288, 8, 821, 12, 537)
  ena-net(P, u, 414, 288, 829 / 621, W, (
    ("TC", "DR", 0.82), ("TC", "Perf", 1.0), ("DR", "Data", 0.57),
    ("DR", "Perf", 0.87), ("DR", "Client", 0.08),
  ), color: rgb("#3a5fc0"), max-w: 5.6, faint: 0.05)
  draw.circle(P(420, 287), radius: 4.2 * u * 1cm, fill: rgb("#3a5fc0"), stroke: none)
})
