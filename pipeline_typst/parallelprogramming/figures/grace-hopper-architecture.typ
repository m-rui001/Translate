// =====================================================================
// 图 42.9  NVIDIA Grace Hopper Superchip (GH200) 架构
// 原图：pipeline_typst/parallelprogramming/figures/img/grace-hopper-architecture.png（4210×1972 px）
// Grace CPU 通过 NVLink-C2C（900 GB/s）与 Hopper GPU 相连，组成硬件一致性（Hardware Consistency）域；
// 左侧为高速 I/O（4× 16× PCIe-5），右侧为 NVLink 网络（18× NVLink 4）。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 468 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let ggreen = rgb("#6fbf2a")
#let dgreen = rgb("#5aa82a")
#let lgreen = rgb("#a6d860")
#let teal = rgb("#0f7a5a")
#let blue = rgb("#1f6fd0")
#let orange = rgb("#ef6c00")
#let navy = rgb("#10245e")

// 绿色双箭头
#let gdbl(x1, y1, x2, y2, col: ggreen) = {
  ln(P(x1, y1), P(x2, y2), thick: 1.53pt, fill: col, arrow: true, start-arrow: true, scale: 0.65)
}

// 绿色处理器核心块（网格填充）
#let coreblock(x0, y0, x1, y1, label, cols: 4, rows: 4) = {
  rc(P(x0, y0), P(x1, y1), fill: rgb("#4a9a1a"), stroke: 1.18pt + rgb("#2f6a10"))
  let cw = (x1 - x0) / cols
  let ch = (y1 - y0) / rows
  for r in range(rows) {
    for c in range(cols) {
      rc(P(x0 + c * cw + 3, y0 + r * ch + 3), P(x1 - (cols - 1 - c) * cw - 3, y1 - (rows - 1 - r) * ch - 3), fill: rgb("#8cc63f"), stroke: 0.47pt + rgb("#4a9a1a"))
    }
  }
  // 中央标签
  let (lx0, ly0, lx1, ly1) = if label == "GRACE CPU" { (x0 + 22, y0 + 44, x1 - 22, y0 + 84) } else { (x0 + 22, y0 + 44, x1 - 22, y0 + 84) }
  rc(P(lx0, ly0), P(lx1, ly1), fill: rgb("#3d8a12"), stroke: 0.71pt + rgb("#2f6a10"))
  tx(P((lx0 + lx1) / 2, (ly0 + ly1) / 2), label, size: 7.07pt, fill: white, weight: "bold")
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 468), fill: white, stroke: none)

  // 顶部标题
  tx(P(497, 12), "NVIDIA Grace Hopper 超级芯片", size: 10.5pt, fill: dgreen, weight: "bold")

  // 灰色超级芯片底座
  rc(P(268, 24), P(718, 370), fill: rgb("#d9d9d9"), stroke: 0pt + rgb("#d9d9d9"), radius: 0.08)
  rc(P(285, 60), P(700, 372), fill: rgb("#d9d9d9"), stroke: 0pt + rgb("#d9d9d9"))

  // 硬件一致性绿色虚线边界
  // 用短线段拼出虚线矩形
  for (x1, y1, x2, y2) in ((281, 51, 895, 51), (895, 51, 895, 344), (895, 344, 281, 344), (281, 344, 281, 51)) {
    ln(P(x1, y1), P(x2, y2), thick: 0.82pt, dash: (1.18pt, 1.18pt), fill: ggreen)
  }
  tx(P(760, 64), "硬件一致性", size: 4.4pt, fill: ggreen, anchor: "west")

  // 左侧 HIGH-SPEED I/O 深青色竖条
  rc(P(117, 96), P(195, 304), fill: teal, stroke: none)
  draw.content(P(156, 200), text(size: 7.65pt, fill: white, weight: "bold", "高速 I/O"), anchor: "center", angle: 90deg)

  // 4x 16x PCIe-5 512 GB/s 方框
  rc(P(217, 172), P(300, 226), fill: white, stroke: 0.94pt + teal)
  tx(P(258, 183), "4x", size: 4.71pt, fill: teal, weight: "bold")
  tx(P(258, 197), "16x PCIe-5", size: 4.36pt, fill: teal, weight: "bold")
  tx(P(258, 212), "512 GB/s", size: 4.71pt, fill: teal, weight: "bold")
  // I/O 与 Grace 之间的两条粗双箭头
  gdbl(198, 145, 296, 145, col: teal)
  gdbl(198, 252, 296, 252, col: teal)
  // PCIe 方框两侧的绿色双箭头
  gdbl(198, 199, 215, 199)
  gdbl(302, 199, 309, 199)

  // GRACE CPU 核心块
  coreblock(310, 125, 448, 268, "GRACE CPU", cols: 4, rows: 4)
  // 上下 LPDDR5X 内存条
  rc(P(309, 71), P(446, 105), fill: blue, stroke: none)
  tx(P(377, 83), "CPU LPDDR5X", size: 5.59pt, fill: white, weight: "bold")
  tx(P(377, 96), "≤ 512 GB", size: 5.59pt, fill: white, weight: "bold")
  rc(P(309, 288), P(446, 322), fill: blue, stroke: none)
  tx(P(377, 299), "CPU LPDDR5X", size: 5.59pt, fill: white, weight: "bold")
  tx(P(377, 312), "≤ 512 GB", size: 5.59pt, fill: white, weight: "bold")
  // 蓝色双箭头
  gdbl(370, 105, 370, 125, col: blue)
  gdbl(370, 268, 370, 288, col: blue)
  // ≤546 GB/s 标记
  rc(P(347, 134), P(402, 153), fill: white, stroke: 0.71pt + blue)
  tx(P(374, 143), "≤546 GB/s", size: 4.47pt, fill: blue, weight: "bold")

  // NVLink-C2C 竖直方框
  rc(P(459, 121), P(510, 249), fill: rgb("#d9edc4"), stroke: 0.82pt + ggreen)
  draw.content(P(484, 185), text(size: 4.6pt, fill: ink, weight: "bold", "NVLINK C2C 900 GB/s"), anchor: "center", angle: 90deg)
  // C2C 两侧绿色双箭头
  gdbl(448, 185, 458, 185)
  gdbl(511, 185, 526, 185)

  // HOPPER GPU 核心块
  coreblock(527, 121, 665, 268, "HOPPER GPU", cols: 4, rows: 4)
  // 上下 HBM3
  rc(P(528, 70), P(666, 104), fill: orange, stroke: none)
  tx(P(597, 81), "GPU HBM3", size: 5.59pt, fill: white, weight: "bold")
  tx(P(597, 94), "≤ 96 GB HBM3", size: 5.59pt, fill: white, weight: "bold")
  rc(P(528, 288), P(666, 322), fill: orange, stroke: none)
  tx(P(597, 299), "GPU HBM3", size: 5.59pt, fill: white, weight: "bold")
  tx(P(597, 312), "≤ 96 GB HBM3", size: 5.59pt, fill: white, weight: "bold")
  // 橙色双箭头
  gdbl(596, 104, 596, 121, col: orange)
  gdbl(596, 268, 596, 288, col: orange)
  // ≤3000 GB/s 标记
  rc(P(555, 131), P(614, 152), fill: white, stroke: 0.71pt + orange)
  tx(P(584, 141), "≤3000 GB/s", size: 4.47pt, fill: orange, weight: "bold")

  // 右侧 NVLink 网络竖条
  rc(P(783, 91), P(858, 305), fill: rgb("#7fc81f"), stroke: none)
  draw.content(P(820, 198), text(size: 4.6pt, fill: white, weight: "bold", "NVLINK NETWORK  ≤ 256 GPUs"), anchor: "center", angle: 90deg)
  // 18 条绿色水平双箭头
  for i in range(18) {
    let yy = 133 + i * 6.1
    gdbl(666, yy, 782, yy, col: ggreen)
  }
  // 18x NVLINK 4 900 GB/s 方框
  rc(P(679, 180), P(769, 220), fill: white, stroke: 0.94pt + ggreen)
  tx(P(724, 190), "18 条 NVLink 4", size: 4.2pt, fill: dgreen, weight: "bold")
  tx(P(724, 205), "900 GB/s", size: 4.4pt, fill: dgreen, weight: "bold")

  // 右下角规格框
  rc(P(765, 354), P(970, 459), fill: white, stroke: 0.82pt + ink)
  tx(P(780, 384), "256GB LPDDR5X", size: 9.5pt, weight: "bold", anchor: "west")
  tx(P(780, 432), "96GB HBM3", size: 9.5pt, weight: "bold", anchor: "west")

  // 底部标题 NVIDIA GH200
  tx(P(555, 415), "NVIDIA GH200", size: 15.31pt, font: ("Times New Roman", "Noto Serif SC"))

  // 左下角 TACC 徽标
  tx(P(55, 440), "TACC", size: 20.02pt, fill: navy, weight: "bold", anchor: "west")
})
