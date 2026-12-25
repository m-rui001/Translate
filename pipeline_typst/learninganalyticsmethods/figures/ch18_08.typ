// 原图：figures/ch18_08.png（837×550px）。FirstGame（蓝）与 SecondGame（红）的 ENA 相减平均网络。
// 注：原图此处图注配色与 03 相反（蓝=FirstGame、红=SecondGame），以原图为准。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 837
#let H = 550
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 550 / 837 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-axes(P, 418, 291, 8, 829, 8, 542)
  ena-net(P, u, 418, 291, 837 / 621, W, (
    ("TC", "Client", 0.12), ("TC", "Collab", 0.09), ("DR", "Collab", 0.38),
    ("Data", "Collab", 0.22), ("Perf", "Client", 0.20), ("Client", "Collab", 0.08),
  ), color: rgb("#e05050"), max-w: 5.2, min-alpha: 0.15, max-alpha: 0.75, node-fill: rgb("#777777"), core: rgb("#cccccc"))
  ena-net(P, u, 418, 291, 837 / 621, W, (
    ("TC", "Perf", 0.22), ("DR", "Data", 0.10), ("DR", "Perf", 0.82),
  ), color: rgb("#4a68c8"), max-w: 5.2, min-alpha: 0.15, max-alpha: 0.85, labels: false)
})
