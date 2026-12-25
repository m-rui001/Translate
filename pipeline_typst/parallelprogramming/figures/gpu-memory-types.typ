// =====================================================================
// 图 42.6  Grace/Hopper 内存分配类型
// 原图：pipeline_typst/parallelprogramming/figures/gpu-memory-types.png（4500×2813 px）
// 四种类型：pageable memory / pinned memory / mapped memory / unified memory；
// 每列展示 Device 与 Host 两个框、数据搬运箭头及难度标注。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 625 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let green-dram = rgb("#2e7d32")
#let blue-mem = rgb("#1e50a0")
#let purple = rgb("#5b2c8d")
#let teal = rgb("#0b6f8a")
#let red = rgb("#e00000")
#let orange = rgb("#f08a24")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 625), fill: white, stroke: none)

  // 标题与橙色分隔线
  tx(P(32, 58), "Grace/Hopper 内存分配类型", size: 12.5pt, anchor: "west")
  for i in range(40) {
    let x = 15 + i * 25
    ln(P(x, 92 + calc.sin(i) * 2), P(x + 26, 92 - calc.sin(i) * 2), thick: 1.53pt, fill: orange)
  }

  let col(x0, title) = {
    tx(P(x0 + 110, 128), title, size: 14.72pt, anchor: "center")
    rc(P(x0, 145), P(x0 + 225, 260), fill: white, stroke: 0.82pt + ink)
    tx(P(x0 + 8, 158), "设备", size: 5.89pt, anchor: "west")
    rc(P(x0, 383), P(x0 + 225, 440), fill: white, stroke: 0.82pt + ink)
    tx(P(x0 + 8, 396), "主机", size: 5.89pt, anchor: "west")
  }
  col(15, "可分页内存")
  col(270, "固定内存")
  col(520, "映射内存")
  col(770, "统一内存")

  // 绿色 DRAM 与蓝色 Pinned/Pageable Memory 通用样式
  let dram(x0, x1) = {
    rc(P(x0, 175), P(x1, 215), fill: green-dram, stroke: 0.82pt + ink)
    tx(P((x0 + x1) / 2, 195), "DRAM", size: 6.48pt, fill: white, weight: "bold", anchor: "center")
  }
  let membox(x0, x1, text1, text2) = {
    rc(P(x0, 405), P(x1, 440), fill: blue-mem, stroke: 0.82pt + ink)
    tx(P((x0 + x1) / 2, 414), text1, size: 5.3pt, fill: white, anchor: "center")
    tx(P((x0 + x1) / 2, 431), text2, size: 5.3pt, fill: white, anchor: "center")
  }
  let uparrow(x, y1, y2) = ln(P(x, y1), P(x, y2), thick: 1.3pt, arrow: true, scale: 0.75)

  // 第 1 列：pageable memory
  dram(155, 225)
  membox(20, 120, "可分页", "内存")
  membox(155, 225, "固定", "内存")
  ln(P(122, 422), P(152, 422), thick: 1.18pt, arrow: true, scale: 0.7)
  uparrow(190, 405, 215)

  // 第 2 列：pinned memory
  dram(410, 480)
  membox(410, 480, "固定", "内存")
  uparrow(445, 405, 215)

  // 第 3 列：mapped memory
  dram(650, 730)
  // 竖直的 memory page 蓝条
  rc(P(553, 175), P(593, 440), fill: rgb("#2b3f9e"), stroke: 0.82pt + ink)
  draw.content(P(573, 300), text(size: 8.83pt, fill: white, "内存页"), anchor: "center", angle: 90deg)
  membox(650, 730, "固定", "内存")
  // DRAM / Pinned 分别向左指向 memory page 的蓝色箭头
  ln(P(650, 195), P(596, 195), thick: 1.18pt, fill: rgb("#2b3f9e"), arrow: true, scale: 0.7)
  ln(P(650, 422), P(596, 422), thick: 1.18pt, fill: rgb("#2b3f9e"), arrow: true, scale: 0.7)
  // Pinned -> DRAM 的黑色箭头，带红色叉
  uparrow(688, 405, 215)
  ln(P(668, 265), P(708, 305), thick: 1.77pt, fill: red)
  ln(P(708, 265), P(668, 305), thick: 1.77pt, fill: red)

  // 第 4 列：unified memory
  dram(900, 980)
  rc(P(805, 175), P(845, 440), fill: rgb("#2b3f9e"), stroke: 0.82pt + ink)
  draw.content(P(825, 300), text(size: 8.83pt, fill: white, "统一内存"), anchor: "center", angle: 90deg)
  membox(900, 980, "固定", "内存")
  // 两个大红叉
  ln(P(900, 170), P(985, 235), thick: 2.36pt, fill: red)
  ln(P(985, 170), P(900, 235), thick: 2.36pt, fill: red)
  ln(P(900, 395), P(985, 450), thick: 2.36pt, fill: red)
  ln(P(985, 395), P(900, 450), thick: 2.36pt, fill: red)

  // 底部说明文字
  let cap(x, lines, col) = {
    for (i, (t, sz)) in lines.enumerate() {
      tx(P(x, 476 + i * 30), t, size: sz, fill: col, anchor: "center")
    }
  }
  cap(125, (("两次内存分配", 5.6pt), ("两次数据传输", 5.6pt), ("最难", 9pt)), red)
  cap(380, (("两次内存分配", 5.6pt), ("一次数据传输", 5.6pt), ("较难", 9pt)), purple)
  cap(635, (("一次 CPU 内存分配", 5.6pt), ("无显式数据传输", 5.6pt), ("较易", 9pt)), teal)
  cap(890, (("统一内存分配", 5.2pt), ("无数据传输", 5.6pt), ("最易", 9pt)), rgb("#00a040"))

  // TACC 徽标与页码
  tx(P(28, 594), "TACC", size: 18pt, fill: rgb("#1b2a7a"), weight: "bold", anchor: "west")
  tx(P(972, 600), "72", size: 6.5pt, fill: luma(130), anchor: "east")
})
