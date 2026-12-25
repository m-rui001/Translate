// 原图：figures/ch18_03.png（848×558px）。FirstGame（红）与 SecondGame（蓝）的 ENA 相减平均网络。
// 红、蓝半透明边分别表示两组的正/负差异；颜色浅淡的边为弱差异。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 848
#let H = 558
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 558 / 848 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-axes(P, 424, 296, 8, 840, 8, 550)
  ena-net(P, u, 424, 296, 848 / 621, W, (
    ("TC", "Client", 0.10), ("TC", "Collab", 0.22), ("Data", "Collab", 0.28),
    ("Perf", "Client", 0.18), ("Client", "Collab", 0.10),
  ), color: rgb("#e05050"), max-w: 5.0, min-alpha: 0.15, max-alpha: 0.7, node-fill: rgb("#777777"), core: rgb("#cccccc"))
  ena-net(P, u, 424, 296, 848 / 621, W, (
    ("DR", "Data", 0.12), ("DR", "Perf", 0.85),
  ), color: rgb("#4a68c8"), max-w: 5.0, min-alpha: 0.15, max-alpha: 0.8, labels: false)
})
