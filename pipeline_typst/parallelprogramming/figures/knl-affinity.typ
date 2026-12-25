// =====================================================================
// 图 42.11  KNL (Xeon Phi) 的 lstopo 拓扑与亲和性
// 原图：pipeline_typst/parallelprogramming/figures/img/knl-affinity.png（1633×1125 px）
// 机器共 96 GB 主存（4×24GB DDR4）+ 4×16GB MCDRAM，74 个核心分属 4 个 NUMA 节点；
// 每个核心含 4 个硬件线程 PU（P#i、P#(i+64)、P#(i+128)、P#(i+192)），共享 L2 / L1d / L1i；
// 右侧为 PCIe 设备；中央放大框展示 Core P#20 与 Core P#21 及其缓存层级。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 689 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.36pt, lang: "en")

#let gborder = rgb("#5aa82a")
#let redbox = rgb("#e02020")
#let bluebox = rgb("#2a9fd0")
#let greenbox = rgb("#4aa82a")
#let brownbox = rgb("#a08050")
#let graybox = rgb("#9a9a9a")

// 单个核心框（含 2×2 个 PU）
#let core(x, y, w, h, i, hi: none) = {
  rc(P(x, y), P(x + w, y + h), fill: rgb("#d9d9d9"), stroke: 0.29pt + luma(120))
  tx(P(x + w / 2, y + 5), "Core P#" + str(i), size: 2.47pt)
  let pw = (w - 6) / 2
  let ph = (h - 14) / 2
  let labels = ("P#" + str(i), "P#" + str(i + 64), "P#" + str(i + 128), "P#" + str(i + 192))
  for k in range(4) {
    let c = calc.rem(k, 2)
    let r = calc.floor(k / 2)
    let px = x + 2 + c * (pw + 2)
    let py = y + 10 + r * (ph + 1)
    rc(P(px, py), P(px + pw, py + ph), fill: rgb("#eeeeee"), stroke: 0.24pt + luma(120))
    tx(P(px + pw / 2, py + ph / 2), labels.at(k), size: 2pt)
  }
  if hi != none {
    // 高亮彩色外框
    rc(P(x - 1, y - 1), P(x + w + 1, y + h + 1), fill: none, stroke: 1.3pt + hi)
  }
}

// 一组缓存条（L2 / L1d / L1i）
#let caches(y, x0, x1, n: 3, l1: 6) = {
  // L2 行
  let w2 = (x1 - x0) / n
  for i in range(n) {
    rc(P(x0 + i * w2 + 1, y), P(x0 + (i + 1) * w2 - 1, y + 10), fill: white, stroke: 0.29pt + luma(110))
    tx(P(x0 + (i + 0.5) * w2, y + 5), "L2 (1024KB)", size: 2pt)
  }
  // L1d / L1i 行
  let w1 = (x1 - x0) / l1
  for i in range(l1) {
    rc(P(x0 + i * w1 + 0.5, y + 12), P(x0 + (i + 1) * w1 - 0.5, y + 20), fill: white, stroke: 0.24pt + luma(120))
    tx(P(x0 + (i + 0.5) * w1, y + 16), "L1d (32KB)", size: 1.65pt)
    rc(P(x0 + i * w1 + 0.5, y + 21), P(x0 + (i + 1) * w1 - 0.5, y + 29), fill: white, stroke: 0.24pt + luma(120))
    tx(P(x0 + (i + 0.5) * w1, y + 25), "L1i (32KB)", size: 1.65pt)
  }
}

// 一行核心（给定起始编号与个数）
#let crow(y, start, count, x0: 28, x1: 872, hi: none, hi-start: 0, hi-end: 0) = {
  let w = (x1 - x0) / count
  caches(y - 32, x0, x1, n: calc.max(1, calc.floor(count / 5)), l1: calc.floor(count / 2))
  for k in range(count) {
    let i = start + k
    let box = rc(P(x0 + k * w, y), P(x0 + (k + 1) * w, y + 44), fill: none, stroke: 0.29pt + luma(150))
    core(x0 + k * w, y, w, 44, i)
  }
}

// 彩色分组外框
#let group(x0, y0, x1, y1, col) = {
  rc(P(x0, y0), P(x1, y1), fill: none, stroke: 1.41pt + col)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 689), fill: white, stroke: none)

  // 机器外框与 NUMA 外框
  rc(P(4, 4), P(890, 680), fill: none, stroke: 0.59pt + gborder)
  tx(P(6, 9), "Machine (96GB total)", size: 2.59pt, anchor: "west")
  rc(P(10, 18), P(884, 678), fill: rgb("#f4f8ee"), stroke: 0.59pt + gborder)
  // NUMA 节点标签
  tx(P(14, 23), "NUMA Node P#0", size: 2.83pt, anchor: "west")

  // 第 1 组：cores 0..13
  crow(78, 0, 14, hi: redbox)
  // 第 2 组：cores 14..27
  crow(178, 14, 14, x0: 28, x1: 872, hi: graybox)
  // 第 3 组：cores 28..39
  crow(290, 28, 12, x0: 28, x1: 872)
  group(28, 286, 872, 336, greenbox)
  // 第 4 组：cores 40..51
  crow(396, 40, 12, x0: 28, x1: 872)
  group(28, 392, 872, 442, bluebox)
  // 第 5 组：cores 52..65
  crow(492, 52, 14, x0: 28, x1: 872)
  group(28, 488, 872, 538, bluebox)
  // 第 6 组：cores 66..73
  crow(628, 66, 8, x0: 28, x1: 872)
  group(28, 624, 872, 674, brownbox)

  // 右侧 PCIe 设备
  tx(P(998, 22), "PCI 8086:6fa0", anchor: "east", size: 2.36pt)
  rc(P(920, 8), P(984, 40), fill: rgb("#cfe2b8"), stroke: 0.35pt + luma(90))
  rc(P(928, 18), P(952, 36), fill: white, stroke: 0.29pt + luma(120))
  tx(P(940, 27), "IO", size: 2.12pt)
  rc(P(956, 18), P(980, 36), fill: white, stroke: 0.29pt + luma(120))
  tx(P(968, 27), "mfl_0", size: 2pt)

  tx(P(998, 66), "PCI 8086:8d62", anchor: "east", size: 2.36pt)
  rc(P(920, 52), P(984, 78), fill: rgb("#d9ecd0"), stroke: 0.35pt + luma(90))

  tx(P(998, 112), "PCI 102b:0522", anchor: "east", size: 2.36pt)
  rc(P(920, 90), P(984, 138), fill: rgb("#cfe2b8"), stroke: 0.35pt + luma(90))
  rc(P(928, 98), P(976, 116), fill: white, stroke: 0.29pt + luma(120))
  tx(P(952, 107), "card0", size: 2.12pt)
  rc(P(928, 120), P(976, 134), fill: white, stroke: 0.29pt + luma(120))
  tx(P(952, 127), "controlD64", size: 1.88pt)

  tx(P(998, 160), "PCI 8086:1533", anchor: "east", size: 2.36pt)
  rc(P(920, 146), P(984, 172), fill: rgb("#cfe2b8"), stroke: 0.35pt + luma(90))
  rc(P(935, 152), P(969, 166), fill: white, stroke: 0.29pt + luma(120))
  tx(P(952, 159), "eno1", size: 2.12pt)

  tx(P(998, 204), "PCI 8086:1533", anchor: "east", size: 2.36pt)
  rc(P(920, 190), P(984, 216), fill: rgb("#cfe2b8"), stroke: 0.35pt + luma(90))
  rc(P(935, 196), P(969, 210), fill: white, stroke: 0.29pt + luma(120))
  tx(P(952, 203), "eno2", size: 2.12pt)

  tx(P(998, 248), "PCI 8086:8d02", anchor: "east", size: 2.36pt)
  rc(P(920, 234), P(984, 262), fill: rgb("#cfe2b8"), stroke: 0.35pt + luma(90))
  rc(P(935, 240), P(969, 256), fill: white, stroke: 0.29pt + luma(120))
  tx(P(952, 248), "sda", size: 2.12pt)

  // 连接线：机器右缘到 PCI 设备
  ln(P(890, 24), P(920, 24), thick: 0.29pt)
  ln(P(890, 140), P(920, 140), thick: 0.29pt)
  ln(P(890, 250), P(920, 250), thick: 0.29pt)
  // 右侧 Memory (96GB total) 竖框
  rc(P(880, 470), P(984, 676), fill: rgb("#cfe2b8"), stroke: 0.47pt + luma(90))
  draw.content(P(932, 573), text(size: 4.71pt, weight: "bold", "Memory (96GB total)"), anchor: "center", angle: 90deg)

  // 中央放大框（Core P#20 / P#21 的缓存与核心）
  rc(P(398, 272), P(718, 462), fill: white, stroke: 0.59pt + luma(120), radius: 0.04)
  // L2 / L1d / L1i 大框
  rc(P(402, 278), P(706, 304), fill: white, stroke: 0.71pt + luma(70))
  tx(P(422, 291), "L2 (1024KB)", size: 4.95pt, anchor: "west")
  rc(P(402, 310), P(545, 336), fill: white, stroke: 0.71pt + luma(70))
  tx(P(418, 323), "L1d (32KB)", size: 4.95pt, anchor: "west")
  rc(P(555, 310), P(706, 336), fill: white, stroke: 0.71pt + luma(70))
  tx(P(570, 323), "L1d (32KB)", size: 4.95pt, anchor: "west")
  rc(P(402, 342), P(545, 366), fill: white, stroke: 0.71pt + luma(70))
  tx(P(418, 354), "L1i (32KB)", size: 4.95pt, anchor: "west")
  rc(P(555, 342), P(706, 366), fill: white, stroke: 0.71pt + luma(70))
  tx(P(570, 354), "L1i (32KB)", size: 4.95pt, anchor: "west")
  // 放大的两个核心
  rc(P(402, 374), P(548, 458), fill: rgb("#b0b0b0"), stroke: 1.53pt + redbox)
  tx(P(414, 386), "Core P#20", size: 4.95pt, anchor: "west")
  for (k, lab) in ((0, "PU P#16"), (1, "PU P#84"), (2, "PU P#152"), (3, "PU P#220")) {
    let c = calc.rem(k, 2)
    let r = calc.floor(k / 2)
    let px = 406 + c * 70
    let py = 394 + r * 30
    rc(P(px, py), P(px + 66, py + 26), fill: white, stroke: 0.41pt + luma(80))
    tx(P(px + 33, py + 13), lab, size: 4.36pt)
  }
  rc(P(558, 374), P(704, 458), fill: rgb("#b0b0b0"), stroke: 1.53pt + greenbox)
  tx(P(570, 386), "Core P#21", size: 4.95pt, anchor: "west")
  for (k, lab) in ((0, "PU P#17"), (1, "PU P#85"), (2, "PU P#153"), (3, "PU P#221")) {
    let c = calc.rem(k, 2)
    let r = calc.floor(k / 2)
    let px = 562 + c * 70
    let py = 394 + r * 30
    rc(P(px, py), P(px + 66, py + 26), fill: white, stroke: 0.41pt + luma(80))
    tx(P(px + 33, py + 13), lab, size: 4.36pt)
  }

  // 两条黑色指引线：从原核心框指向放大框
  ln(P(324, 122), P(400, 390), thick: 1.3pt)
  ln(P(430, 122), P(556, 390), thick: 1.3pt)
  ln(P(540, 216), P(676, 458), thick: 1.3pt)

  // 底部主机信息
  tx(P(4, 684), "Host: tb2-083.stampede.tacc.utexas.edu   Indexes: physical   Date: Thu 27 Oct 2016 04:13:28 PM CDT", size: 2.24pt, anchor: "west")
})
