// 原图：figures/ch18_16.png（779×752px）。FirstGame（红）与 SecondGame（蓝）差异的 ONA 相减网络。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 779
#let H = 752
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 752 / 779 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "Subtracted mean network: FirstGame (red) vs SecondGame (blue)", y: 16, font-px: 12.5)
  ena-axes(P, 420, 392, 8, 771, 40, 744)
  let s = 779 / 633
  ona-net(P, u, 420, 392, s, W, (
    ("TC", "Client", 0.45, rgb("#e85060")), ("TC", "Data", 0.38, rgb("#e85060")),
    ("TC", "DR", 0.15, rgb("#e85060")), ("TC", "Perf", 0.25, rgb("#e85060")),
    ("DR", "Client", 0.20, rgb("#e85060")), ("DR", "Collab", 0.15, rgb("#e85060")),
    ("Data", "Client", 0.20, rgb("#e85060")),
  ), ribbon-w: 30.0, labels: false)
  ona-net(P, u, 420, 392, s, W, (
    ("DR", "Perf", 0.50, rgb("#4a55c8")), ("DR", "Data", 0.45, rgb("#4a55c8")),
    ("Data", "Perf", 0.30, rgb("#4a55c8")), ("Client", "Perf", 0.35, rgb("#4a55c8")),
    ("TC", "Perf", 0.20, rgb("#4a55c8")), ("DR", "Collab", 0.10, rgb("#4a55c8")),
  ), ribbon-w: 30.0, core: rgb("#c8c8f0"))
})
