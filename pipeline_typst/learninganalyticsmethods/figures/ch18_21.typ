// 原图：figures/ch18_21.png（575×604px）。FirstGame（红）与 SecondGame（蓝）差异的 ONA 相减网络 + 个体点云。
// 中央散点簇：红点（FirstGame 学生）与蓝点（SecondGame 学生）聚集在坐标轴交点附近。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 575
#let H = 604
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 604 / 575 * 1cm, margin: 0pt, fill: white)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "差异：第一局（红）对第二局（蓝）", y: 14, font-px: 12.2)
  ena-axes(P, 288, 315, 8, 567, 38, 596)
  let s = 575 / 633
  ona-net(P, u, 288, 315, s, W, (
    ("TC", "Client", 0.35, rgb("#e85060")), ("TC", "Data", 0.30, rgb("#e85060")),
    ("TC", "DR", 0.15, rgb("#e85060")), ("TC", "Perf", 0.18, rgb("#e85060")),
    ("DR", "Client", 0.12, rgb("#e85060")), ("DR", "Collab", 0.10, rgb("#e85060")),
  ), ribbon-w: 26.0, labels: false)
  ona-net(P, u, 288, 315, s, W, (
    ("DR", "Perf", 0.25, rgb("#4a55c8")), ("DR", "Data", 0.18, rgb("#4a55c8")),
    ("Data", "Perf", 0.16, rgb("#4a55c8")), ("Client", "Perf", 0.15, rgb("#4a55c8")),
    ("TC", "Perf", 0.12, rgb("#4a55c8")),
  ), ribbon-w: 26.0, core: rgb("#c8c8f0"),
     node-r: (DR: 6.0, TC: 13.0, Client: 6.0, Collab: 8.0, Data: 7.0, Perf: 9.0))
  // 个体点云：红点与蓝点（按原图相对位置）
  let reds = ((278,300),(283,304),(287,309),(281,312),(291,315),(285,319),(276,321),(292,324),(288,328),(280,330),(295,305),(298,318),(286,336),(293,340),(274,313))
  let blues = ((300,306),(304,311),(298,314),(305,317),(302,321),(309,324),(296,325),(307,331),(310,306),(301,334),(304,327))
  for pt in reds { draw.circle(P(pt.at(0), pt.at(1)), radius: 2.8 * u * 1cm, fill: rgb("#d62728"), stroke: none) }
  for pt in blues { draw.circle(P(pt.at(0), pt.at(1)), radius: 2.8 * u * 1cm, fill: rgb("#2a3ac8"), stroke: none) }
})
