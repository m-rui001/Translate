// =====================================================================
// 图 45.3  Stampede 计算节点结构（lstopo 拓扑图）
// 原图：pipeline_typst/parallelprogramming/figures/stampede-compute.png（3088×2350 px）
// 1 台机器 32GB，2 个 NUMA 节点（各 16GB），每节点 1 socket、8 core；
// 右侧为各 NUMA 节点的 PCI 设备（网卡 eth0/eth1/ib0 与磁盘 sda 等）。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1568
#let H = 1193 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "en")

#let green-bg = rgb("#e6f2c8")
#let pink-bg = rgb("#f8e0e0")
#let gray-bg = rgb("#e8e8e8")
#let core-bg = rgb("#c9c9c9")
#let pci-bg = rgb("#cfe2c0")

// PCI 设备框（带 1 或 2 个内部子框）
#let pci(x0, y0, x1, y1, title, subs) = {
  rc(P(x0, y0), P(x1, y1), fill: pci-bg, stroke: 1.1pt + rgb("#555555"))
  tx(P(x0 + 6, y0 + 14), title, size: 4.4pt, anchor: "west")
  let n = subs.len()
  for (i, s) in subs.enumerate() {
    let sy = y0 + 26 + i * 46
    rc(P(x0 + 18, sy), P(x0 + 122, sy + 38), fill: rgb("#e8e8e8"), stroke: 1pt + rgb("#888888"))
    tx(P(x0 + 70, sy + 19), s, size: 4.4pt)
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1568, 1193), fill: white, stroke: none)

  // 最外层 Machine 框
  rc(P(8, 10), P(1520, 1120), fill: white, stroke: 1.2pt + rgb("#555555"))
  tx(P(18, 28), "Machine (32GB)", size: 6.2pt, anchor: "west")

  // ================= NUMA Node 0 =================
  rc(P(18, 48), P(1538, 545), fill: green-bg, stroke: 1.6pt + rgb("#6a9a3a"), radius: 3pt)
  rc(P(32, 62), P(1528, 105), fill: pink-bg, stroke: 1.2pt + rgb("#555555"))
  tx(P(42, 84), "NUMA Node P#0 (16GB)", size: 6.2pt, anchor: "west")
  rc(P(25, 112), P(1145, 540), fill: gray-bg, stroke: 1.2pt + rgb("#555555"))
  tx(P(38, 126), "Socket P#0", size: 6.2pt, anchor: "west")
  // L3
  rc(P(45, 138), P(1128, 162), fill: white, stroke: 1pt + rgb("#888888"))
  tx(P(58, 150), "L3 (20MB)", size: 5.6pt, anchor: "west")
  // 8 core 的缓存与 core 框
  for i in range(8) {
    let x = 45 + i * 136
    rc(P(x, 174), P(x + 118, 222), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 198), "L2 (256KB)", size: 4.4pt)
    rc(P(x, 232), P(x + 118, 276), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 254), "L1d (32KB)", size: 4.4pt)
    rc(P(x, 286), P(x + 118, 330), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 308), "L1i (32KB)", size: 4.4pt)
    rc(P(x, 342), P(x + 118, 440), fill: core-bg, stroke: 1.2pt + rgb("#555555"))
    tx(P(x + 59, 360), "Core P#" + str(i), size: 4.9pt)
    rc(P(x + 12, 378), P(x + 106, 418), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 398), "PU P#" + str(i), size: 4.9pt)
  }
  // 右侧 PCI 设备（node 0）
  pci(1305, 112, 1478, 215, "PCI 8086:1521", ("eth0",))
  pci(1305, 230, 1478, 340, "PCI 8086:1521", ("eth1",))
  rc(P(1380, 350), P(1545, 392), fill: pci-bg, stroke: 1.1pt + rgb("#555555"))
  tx(P(1460, 371), "PCI 1a03:2000", size: 4.4pt)
  pci(1230, 400, 1385, 520, "PCI 8086:1d02", ("sda",))

  // ================= NUMA Node 1 =================
  rc(P(18, 565), P(1478, 1055), fill: green-bg, stroke: 1.6pt + rgb("#6a9a3a"), radius: 3pt)
  rc(P(32, 580), P(1460, 625), fill: pink-bg, stroke: 1.2pt + rgb("#555555"))
  tx(P(42, 602), "NUMA Node P#1 (16GB)", size: 6.2pt, anchor: "west")
  rc(P(25, 632), P(1145, 1048), fill: gray-bg, stroke: 1.2pt + rgb("#555555"))
  tx(P(38, 646), "Socket P#1", size: 6.2pt, anchor: "west")
  rc(P(45, 658), P(1128, 682), fill: white, stroke: 1pt + rgb("#888888"))
  tx(P(58, 670), "L3 (20MB)", size: 5.6pt, anchor: "west")
  for i in range(8) {
    let x = 45 + i * 136
    rc(P(x, 694), P(x + 118, 742), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 718), "L2 (256KB)", size: 4.4pt)
    rc(P(x, 752), P(x + 118, 796), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 774), "L1d (32KB)", size: 4.4pt)
    rc(P(x, 806), P(x + 118, 850), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 828), "L1i (32KB)", size: 4.4pt)
    rc(P(x, 862), P(x + 118, 960), fill: core-bg, stroke: 1.2pt + rgb("#555555"))
    tx(P(x + 59, 880), "Core P#" + str(i), size: 4.9pt)
    rc(P(x + 12, 898), P(x + 106, 938), fill: white, stroke: 1pt + rgb("#888888"))
    tx(P(x + 59, 918), "PU P#" + str(8 + i), size: 4.9pt)
  }
  // 右侧 PCI 设备（node 1）
  pci(1305, 615, 1478, 790, "PCI 15b3:1003", ("ib0", "mlx4_0"))
  rc(P(1280, 795), P(1460, 838), fill: pci-bg, stroke: 1.1pt + rgb("#555555"))
  tx(P(1370, 816), "PCI 8086:225c", size: 4.4pt)

  // 底部信息
  tx(P(14, 1145), "Host: c401-402.stampede.tacc.utexas.edu", size: 5.6pt, anchor: "west")
  tx(P(14, 1163), "Indexes: physical", size: 5.6pt, anchor: "west")
  tx(P(14, 1181), "Date: Tue 07 Jun 2016 01:06:43 PM CDT", size: 5.6pt, anchor: "west")
})
