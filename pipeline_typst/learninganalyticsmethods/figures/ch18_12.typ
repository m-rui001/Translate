// 原图：figures/ch18_12.png（697×460px）。SecondGame 中 Samuel O 的 ENA 个体网络（蓝边）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 697
#let H = 460
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 460 / 697 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "Individual network: SecondGame.samuel o")
  ena-axes(P, 348, 242, 8, 689, 12, 452)
  ena-net(P, u, 348, 242, 697 / 621, W, (
    ("TC", "DR", 0.70), ("TC", "Perf", 0.64), ("DR", "Data", 0.13),
    ("DR", "Perf", 1.0), ("DR", "Client", 0.06), ("Data", "Perf", 0.11),
  ), color: rgb("#3a5fc0"), max-w: 5.6, faint: 0.05)
  draw.circle(P(352, 243), radius: 4.2 * u * 1cm, fill: rgb("#3a5fc0"), stroke: none)
})
