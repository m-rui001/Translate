// 原图：figures/ch18_02.png（834×545px）。SecondGame 组的 ENA 平均网络。
// 与 FirstGame 相同的六个 ENA 节点，连线为蓝色（蓝色深浅表示平均强度）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 834
#let H = 545
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 545 / 834 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-axes(P, 416, 288, 8, 826, 8, 537)
  ena-net(P, u, 416, 288, 834 / 621, W, (
    ("TC", "DR", 1.0), ("TC", "Perf", 0.74), ("DR", "Data", 0.89),
    ("DR", "Perf", 1.0), ("DR", "Client", 0.07),
  ), color: rgb("#3a5fc0"), max-w: 5.6)
})
