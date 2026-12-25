// =====================================================================
// 图 31.1  按块行划分矩阵
// 原图：pipeline_typst/parallelprogramming/figures/parallel-matrix.png（3765×2540 px）
// 矩阵 A 按行块分给各进程：P0 拿第 0 行块，P1 拿第 1 行块，……，Pi 拿第 i 行块（灰色）；
// 右侧细矩形为对应的本地子向量 x。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 3765
#let H = 2540 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(3765, 2540), fill: white, stroke: none)

  let x0 = 374
  let x1 = 3013
  let xr0 = 3284
  let xr1 = 3337

  // 第 i 个行块的灰色带（在细矩形内也同步标灰）
  rc(P(x0, 828), P(x1, 1260), fill: rgb("#c9c9c9"), stroke: none)
  rc(P(xr0, 828), P(xr1, 1260), fill: rgb("#c9c9c9"), stroke: none)

  // 矩阵外框与右侧子向量外框
  rc(P(x0, 12), P(x1, 2509), fill: none, stroke: 1.2pt + ink)
  rc(P(xr0, 12), P(xr1, 2509), fill: none, stroke: 1.2pt + ink)

  // 行块分界：前两条为虚线（省略），第 i 行块上下为实线
  ln(P(x0, 264), P(3600, 264), thick: 0.9pt, dash: "dashed")
  ln(P(x0, 516), P(3600, 516), thick: 0.9pt, dash: "dashed")
  ln(P(x0, 828), P(3600, 828), thick: 1.2pt)
  ln(P(x0, 1260), P(3600, 1260), thick: 1.2pt)

  // 列方向省略虚线与左上方省略虚线
  ln(P(1541, 1440), P(1541, 1800), thick: 0.9pt, dash: "dashed")
  ln(P(150, 585), P(150, 705), thick: 0.9pt, dash: "dashed")

  // 标签
  tx(P(108, 90), [$P_0$], size: 13pt)
  tx(P(108, 372), [$P_1$], size: 13pt)
  tx(P(108, 1030), [$P_i$], size: 13pt)
  tx(P(2725, 2341), "A", size: 15pt, weight: "bold")
  tx(P(3600, 2329), "x", size: 15pt, weight: "bold")
})
