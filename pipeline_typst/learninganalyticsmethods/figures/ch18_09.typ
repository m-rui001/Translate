// 原图：figures/ch18_09.png（827×542px）。FirstGame 一名学生的 ENA 网络及其对应 ENA 点。
// 单面板：六节点 + 红色连线（该学生个体网络），十字交点附近有一个红色小点（该学生的 ENA 点）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 827
#let H = 542
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 542 / 827 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "Individual network: FirstGame.steven z")
  ena-axes(P, 414, 287, 8, 819, 12, 534)
  ena-net(P, u, 414, 287, 827 / 621, W, (
    ("TC", "DR", 1.0), ("TC", "Perf", 1.0), ("DR", "Data", 1.0),
    ("DR", "Perf", 1.0), ("DR", "Client", 0.10),
  ), color: rgb("#d62728"), max-w: 5.6, faint: 0.05)
  // 该学生的 ENA 点（红点，位于轴交点略偏左）
  draw.circle(P(404, 287), radius: 4.2 * u * 1cm, fill: rgb("#d62728"), stroke: none)
})
