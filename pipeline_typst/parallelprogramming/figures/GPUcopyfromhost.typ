// =====================================================================
// 图 42.10  从主机到设备的内存传输（GPU 显存拷贝）
// 原图：pipeline_typst/parallelprogramming/figures/GPUcopyfromhost.png（2238×1159 px）
// 左：CPU / Bridge / CPU Memory；右：GigaThread / TPC(SM) / Interconnect / L2 / DRAM；
// 绿色大箭头表示数据从 CPU 内存经 PCIe/NVLink 总线拷贝到 GPU 的 DRAM。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 518 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.86pt, lang: "en")

#let g-green = rgb("#8cc63f")
#let g-green-edge = rgb("#6a9f2a")
#let c-blue = rgb("#a8d8f0")
#let c-blue2 = rgb("#cfe8f8")
#let c-red = rgb("#f06a5a")
#let c-mint = rgb("#c9f2c0")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 518), fill: white, stroke: none)

  // ---------- 左侧 CPU 模块 ----------
  rc(P(78, 62), P(306, 218), fill: g-green, stroke: 0.88pt + g-green-edge, radius: 4.42pt)
  rc(P(84, 72), P(300, 102), fill: c-mint, stroke: 0.44pt + rgb("#555555"), radius: 2.76pt)
  tx(P(192, 87), "CPU", size: 4.42pt)
  rc(P(84, 120), P(300, 145), fill: c-red, stroke: 0.44pt + rgb("#555555"))
  tx(P(192, 132), "桥接器", size: 4.14pt)
  rc(P(84, 158), P(300, 208), fill: c-blue2, stroke: 0.44pt + rgb("#555555"), radius: 2.76pt)
  tx(P(192, 182), "CPU 内存", size: 4.14pt)

  // ---------- 右侧 GPU 模块 ----------
  rc(P(520, 18), P(884, 490), fill: g-green, stroke: 0.88pt + g-green-edge, radius: 5.52pt)
  // GigaThread 条
  rc(P(527, 26), P(877, 48), fill: c-red, stroke: 0.44pt + rgb("#555555"))
  tx(P(702, 37), "GigaThread™", size: 4.14pt)

  // 3 个 TPC 列（中间以省略号代替更多）
  let tpc-xs = (527, 648, 772)
  for (ti, tx0) in tpc-xs.enumerate() {
    if ti == 2 {
      // 第三个块与前面相同但稍窄，保留文字
    }
    // 顶部蓝色 SM 块
    rc(P(tx0, 60), P(tx0 + 100, 160), fill: c-blue, stroke: 0.28pt + rgb("#444444"))
    rc(P(tx0, 60), P(tx0 + 100, 82), fill: c-red, stroke: 0.28pt + rgb("#444444"))
    // 中间绿色计算单元网格
    rc(P(tx0, 170), P(tx0 + 100, 300), fill: c-mint, stroke: 0.28pt + rgb("#444444"))
    for k in range(1, 6) {
      ln(P(tx0 + k * 16, 170), P(tx0 + k * 16, 300), thick: 0.28pt, fill: rgb("#333333"))
    }
    for k in range(1, 5) {
      ln(P(tx0, 170 + k * 26), P(tx0 + 100, 170 + k * 26), thick: 0.28pt, fill: rgb("#333333"))
    }
    // 底部蓝色 L1 块
    rc(P(tx0, 310), P(tx0 + 100, 356), fill: c-blue, stroke: 0.28pt + rgb("#444444"))
  }
  tx(P(742, 260), "...", size: 7.73pt, weight: "bold")

  // Interconnect 条
  rc(P(527, 366), P(877, 390), fill: c-red, stroke: 0.44pt + rgb("#555555"))
  tx(P(702, 378), "互连", size: 4.14pt)
  // L2
  rc(P(527, 398), P(877, 442), fill: c-blue2, stroke: 0.44pt + rgb("#555555"))
  tx(P(702, 420), "L2", size: 4.42pt)
  // DRAM
  rc(P(527, 452), P(877, 494), fill: c-blue2, stroke: 0.44pt + rgb("#555555"))
  tx(P(810, 473), "DRAM", size: 4.42pt)

  // ---------- PCIe/NVLink 总线双向箭头 ----------
  ln(P(330, 116), P(508, 116), thick: 1.1pt, fill: g-green-edge, arrow: true, start-arrow: true, scale: 1.2)
  rc(P(352, 98), P(488, 136), fill: white, stroke: none)
  tx(P(420, 118), "PCIe 或 NVLink 总线", size: 3.59pt)

  // ---------- 大号浅绿数据拷贝箭头（CPU Memory → DRAM） ----------
  let pts = (P(250, 185), P(430, 185), P(520, 190), P(600, 230), P(640, 300), P(660, 380), P(665, 420), P(700, 450))
  blob(pts, thick: 1.1pt, stroke-col: rgb("#3f7f3a"), fill-col: rgb("#e8f5e0").transparentize(30%), closed: false, samples: 12)
  // 箭头头部
  poly((P(640, 438), P(700, 478), P(740, 430)), area: rgb("#e8f5e0"), close: true)

  // 说明文字
  tx(P(36, 310), "将输入数据从 CPU 内存复制到", size: 7.73pt, anchor: "west")
  tx(P(36, 340), "GPU 内存", size: 7.73pt, anchor: "west")

  // NVIDIA 徽标与页码
  tx(P(972, 496), "NVIDIA", size: 4.97pt, fill: rgb("#4a9a2a"), weight: "bold")
  tx(P(900, 500), "6", size: 3.31pt, fill: rgb("#888888"))
})
