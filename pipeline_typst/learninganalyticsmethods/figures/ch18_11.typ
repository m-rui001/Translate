// 原图：figures/ch18_11.png（737×483px）。FirstGame 学生（红）与 SecondGame 学生（蓝）的 ENA 相减网络。
// 红/蓝半透明边表示个体差异，轴交点两侧各有一个小点（红点与蓝点）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 737
#let H = 483
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 483 / 737 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "Subtracted network: FirstGame.steven z (red) - SecondGame.samuel o (blue)", font-px: 11.6)
  ena-axes(P, 370, 256, 8, 729, 12, 475)
  ena-net(P, u, 370, 256, 737 / 621, W, (
    ("TC", "Data", 0.31), ("TC", "Client", 0.06), ("DR", "Data", 0.14), ("DR", "Collab", 0.10),
    ("Data", "Collab", 0.18), ("Perf", "Client", 0.63), ("Perf", "Collab", 0.17), ("Client", "Collab", 0.46),
  ), color: rgb("#e05050"), max-w: 5.4, min-alpha: 0.15, max-alpha: 0.8, node-fill: rgb("#555566"), core: rgb("#cccccc"))
  ena-net(P, u, 370, 256, 737 / 621, W, (
    ("TC", "Perf", 0.06), ("DR", "Perf", 1.0), ("DR", "Client", 0.29),
  ), color: rgb("#3a5fc0"), max-w: 5.4, min-alpha: 0.15, max-alpha: 0.85, labels: false)
  // 两个个体点
  draw.circle(P(363, 257), radius: 3.6 * u * 1cm, fill: rgb("#d62728"), stroke: none)
  draw.circle(P(371, 264), radius: 3.6 * u * 1cm, fill: rgb("#3a5fc0"), stroke: none)
})
