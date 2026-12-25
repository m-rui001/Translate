// 原图：figures/ch18_15.png（603×633px）。SecondGame 组的 ONA 平均网络（蓝色粗带）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 603
#let H = 633
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 633 / 603 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "第二局（蓝）平均网络", y: 16, font-px: 13.5)
  ena-axes(P, 302, 330, 8, 595, 40, 625)
  ona-net(P, u, 302, 330, 603 / 633, W, (
    ("TC", "Perf", 0.24, rgb("#4a55c8")), ("TC", "Client", 0.36, rgb("#4a55c8")),
    ("TC", "Data", 0.30, rgb("#4a55c8")), ("TC", "DR", 0.14, rgb("#4a55c8")),
    ("DR", "Data", 0.30, rgb("#4a55c8")), ("DR", "Perf", 0.30, rgb("#4a55c8")),
    ("DR", "Client", 0.20, rgb("#4a55c8")), ("DR", "Collab", 0.15, rgb("#4a55c8")),
    ("Client", "Perf", 0.38, rgb("#4a55c8")), ("Data", "Perf", 0.20, rgb("#4a55c8")),
    ("Data", "Client", 0.10, rgb("#4a55c8")), ("Collab", "Client", 0.10, rgb("#4a55c8")),
    ("Collab", "Data", 0.08, rgb("#4a55c8")),
  ), ribbon-w: 26.0, core: rgb("#c8c8f0"))
})
