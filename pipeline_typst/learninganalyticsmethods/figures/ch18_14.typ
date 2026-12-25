// 原图：figures/ch18_14.png（633×665px）。FirstGame 组的 ONA 平均网络。
// ONA 节点沿用旋转后的六边形布局，节点圆半径按度数变化；红色半透明粗带为平均连接强度。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 633
#let H = 665
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 665 / 633 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "第一局（红）平均网络", y: 16, font-px: 13.5)
  ena-axes(P, 316, 346, 8, 625, 40, 657)
  ona-net(P, u, 316, 346, 1.0, W, (
    ("TC", "Client", 0.55, rgb("#e85060")), ("TC", "Data", 0.40, rgb("#e85060")),
    ("TC", "Perf", 0.32, rgb("#e85060")), ("TC", "DR", 0.14, rgb("#e85060")),
    ("DR", "Data", 0.38, rgb("#e85060")), ("DR", "Perf", 0.30, rgb("#e85060")),
    ("DR", "Client", 0.20, rgb("#e85060")), ("DR", "Collab", 0.16, rgb("#e85060")),
    ("Client", "Perf", 0.45, rgb("#e85060")), ("Data", "Perf", 0.22, rgb("#e85060")),
    ("Data", "Client", 0.16, rgb("#e85060")), ("Collab", "Client", 0.10, rgb("#e85060")),
    ("Collab", "Data", 0.08, rgb("#e85060")),
  ), ribbon-w: 26.0)
})
