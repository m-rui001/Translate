// =====================================================================
// 图 45.5  Lonestar5 计算节点结构（lstopo 拓扑图）
// 原图：pipeline_typst/parallelprogramming/figures/ls5.png（3139×2112 px）
// 1 台机器 64GB，含 2 个 NUMA 节点（各 32GB），每节点 1 个 socket；
// 每个 socket 含 12 个 core、每 core 2 个 PU，以及 L3/L2/L1 缓存。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1568
#let H = 1055 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "en")

#let green-bg = rgb("#e6f2c8")
#let pink-bg = rgb("#f8e0e0")
#let gray-bg = rgb("#e8e8e8")
#let core-bg = rgb("#c9c9c9")

// 一个 NUMA 节点（含 1 个 socket、12 个 core）
#let numa(y0, node-id, pu-base, pu-bottom) = {
  rc(P(10, y0), P(1553, y0 + 418), fill: green-bg, stroke: 1.6pt + rgb("#6a9a3a"), radius: 3pt)
  rc(P(32, y0 + 8), P(1530, y0 + 46), fill: pink-bg, stroke: 1.2pt + rgb("#555555"))
  tx(P(42, y0 + 27), "NUMA Node P#" + str(node-id) + " (32GB)", size: 6.2pt, anchor: "west")
  rc(P(15, y0 + 55), P(1548, y0 + 412), fill: gray-bg, stroke: 1.2pt + rgb("#555555"))
  tx(P(30, y0 + 70), "Socket P#" + str(node-id), size: 6.2pt, anchor: "west")
  // L3
  rc(P(32, y0 + 80), P(1535, y0 + 108), fill: white, stroke: 1pt + rgb("#888888"))
  tx(P(45, y0 + 94), "L3 (30MB)", size: 5.6pt, anchor: "west")
  // 12 个 core 的 L2/L1 与 core 框
  for i in range(12) {
    let x = 32 + i * 125.4
    rc(P(x, y0 + 132), P(x + 115, y0 + 174), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 57, y0 + 153), "L2 (256KB)", size: 4.4pt)
    rc(P(x, y0 + 190), P(x + 115, y0 + 232), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 57, y0 + 211), "L1 (32KB)", size: 4.4pt)
    // core 框
    rc(P(x, y0 + 248), P(x + 115, y0 + 388), fill: core-bg, stroke: 1.2pt + rgb("#555555"))
    let cid = if i < 6 { i } else { i + 2 }
    tx(P(x + 57, y0 + 266), "Core P#" + str(cid), size: 5pt)
    rc(P(x + 12, y0 + 282), P(x + 103, y0 + 318), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 57, y0 + 300), "PU P#" + str(pu-base + i), size: 5pt)
    rc(P(x + 12, y0 + 324), P(x + 103, y0 + 360), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 57, y0 + 342), "PU P#" + str(pu-bottom + i), size: 5pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1568, 1055), fill: white, stroke: none)

  // 最外层 Machine 框
  rc(P(8, 12), P(1555, 1000), fill: white, stroke: 1.2pt + rgb("#555555"))
  tx(P(16, 30), "Machine (64GB)", size: 6.2pt, anchor: "west")

  // 两个 NUMA 节点
  numa(102, 0, 0, 24)
  numa(535, 1, 12, 36)

  // 底部信息
  tx(P(14, 1016), "Host: nid00015", size: 5.6pt, anchor: "west")
  tx(P(14, 1034), "Indexes: physical", size: 5.6pt, anchor: "west")
  tx(P(14, 1052), "Date: Tue 07 Jun 2016 04:18:47 PM CDT", size: 5.6pt, anchor: "west")
})
