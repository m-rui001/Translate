// =====================================================================
// 图 42.12  TACC Ranger 集群的 NUMA 拓扑
// 原图：pipeline_typst/parallelprogramming/figures/ranger-numa.png（1349×660 px）
// 4 颗 AMD Opteron 处理器、各自直连 8 GB 内存（F3），经 IO4 PCIe 桥与
// Passive Midplane、NEM 相连；注意访问部分内存的路径不对称。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 489 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let orange = rgb("#f5a623")
#let blue = rgb("#0000e0")
#let gray = rgb("#b0b0b0")
#let midplane = rgb("#5a5f8a")

// 橙色双向箭头
#let orch(x1, y1, x2, y2) = {
  ln(P(x1, y1), P(x2, y2), thick: 1.77pt, fill: orange, arrow: true, scale: 0.75)
  ln(P(x2, y2), P(x1, y1), thick: 1.77pt, fill: orange, arrow: true, scale: 0.75)
}
// 内存条图标
#let dimm(x0, y0) = {
  rc(P(x0, y0), P(x0 + 118, y0 + 20), fill: rgb("#1b3a1b"), stroke: 0.55pt + ink)
  for i in range(7) {
    rc(P(x0 + 10 + i * 15, y0 + 8), P(x0 + 18 + i * 15, y0 + 18), fill: rgb("#e8f5e8"), stroke: none)
  }
  // 右下角缺口
  rc(P(x0 + 78, y0 + 20), P(x0 + 118, y0 + 26), fill: white, stroke: 0.33pt + ink)
}
// 处理器框（AMD Opteron）
#let opteron(x0, y0) = {
  rc(P(x0, y0), P(x0 + 100, y0 + 90), fill: gray, stroke: 0.55pt + luma(90))
  tx(P(x0 + 50, y0 + 14), "AMD", size: 6.07pt, weight: "bold", anchor: "center")
  tx(P(x0 + 50, y0 + 42), "64", size: 7.18pt, fill: white, weight: "bold")
  tx(P(x0 + 50, y0 + 74), "Opteron", size: 5.52pt, fill: rgb("#8bf58b"))
}
// PCIe 桥
#let bridge(x0, y0) = {
  rc(P(x0, y0), P(x0 + 90, y0 + 80), fill: rgb("#c8c8c8"), stroke: 0.55pt + luma(110))
  rc(P(x0 + 12, y0 + 10), P(x0 + 78, y0 + 70), fill: rgb("#8f8f8f"), stroke: 0.44pt + luma(80))
  tx(P(x0 + 96 + 4, y0 + 20), "Intel", size: 3.31pt, anchor: "west")
  tx(P(x0 + 45, y0 + 36), "IO4", size: 4.42pt, anchor: "center")
  tx(P(x0 + 45, y0 + 52), "PCIe 桥", size: 3.59pt, anchor: "center")
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 489), fill: white, stroke: none)

  // 顶部两条内存
  dimm(2, 4)
  dimm(205, 4)
  // 底部两条内存
  dimm(12, 444)
  dimm(212, 444)

  // 4 颗处理器
  opteron(14, 80)
  opteron(214, 80)
  opteron(14, 305)
  opteron(214, 305)

  // 内存与处理器的橙色双向箭头
  orch(20, 30, 20, 80)
  orch(15, 30, 15, 80) // 右箭头
  orch(60, 82, 60, 30)
  orch(60, 30, 60, 82)
  orch(15, 80, 45, 30)
  orch(45, 30, 15, 80)
  orch(75, 82, 105, 30)
  orch(105, 30, 75, 82)
  orch(220, 30, 220, 80)
  orch(265, 82, 265, 30)
  orch(260, 30, 260, 80)
  orch(220, 80, 250, 30)
  orch(250, 30, 220, 80)
  orch(280, 82, 310, 30)
  orch(310, 30, 280, 82)
  // 底部内存箭头
  orch(20, 395, 20, 444)
  orch(65, 395, 65, 444)
  orch(220, 395, 220, 444)
  orch(265, 395, 265, 444)

  // 处理器间橙色双向箭头
  orch(115, 125, 213, 125)
  orch(115, 350, 213, 350)
  orch(64, 171, 64, 304)
  orch(115, 168, 213, 308)
  orch(213, 168, 115, 308)

  // 竖排 F3 / GB/s 标注
  let vlabel(x, y, s1) = {
    draw.content(P(x, y), text(size: 4.42pt, s1), anchor: "center", angle: 90deg)
  }
  vlabel(38, 58, "F3")
  vlabel(48, 58, "GB/s")
  vlabel(236, 58, "F3")
  vlabel(247, 58, "GB/s")
  vlabel(38, 420, "F3")
  vlabel(48, 420, "GB/s")
  vlabel(236, 420, "F3")
  vlabel(247, 420, "GB/s")

  // PCIe 桥
  bridge(420, 95)
  bridge(420, 300)
  orch(115, 140, 419, 140)
  orch(315, 350, 419, 350)

  // 桥到 Midplane 的蓝色箭头及速率标注
  tx(P(560, 55), "两条 PCIe x8 – 32Gbps", size: 6.07pt, weight: "bold", anchor: "west")
  tx(P(560, 78), "一条 PCIe x4 – 16Gbps", size: 6.07pt, weight: "bold", anchor: "west")
  for yy in (108, 124, 144) {
    ln(P(512, yy), P(790, yy), thick: 1.55pt, fill: blue, arrow: true, scale: 0.7)
    ln(P(790, yy), P(512, yy), thick: 1.55pt, fill: blue, arrow: true, scale: 0.7)
  }

  // Passive Midplane 竖条
  rc(P(795, 45), P(855, 445), fill: midplane, stroke: 1.1pt + blue)
  draw.content(P(825, 245), text(size: 8.28pt, fill: rgb("#f5e642"), weight: "bold", "Passive Midplane"), anchor: "center", angle: 90deg)

  // NEM 框与输出箭头
  rc(P(855, 260), P(955, 365), fill: white, stroke: 0.99pt + blue)
  tx(P(905, 312), "NEM", size: 8.28pt, fill: blue, weight: "bold", anchor: "center")
  ln(P(955, 315), P(998, 315), thick: 1.44pt, fill: blue, arrow: true, scale: 0.7)

  // 底部斜体蓝色注记
  tx(P(380, 405), "注意通往部分内存的", size: 8.28pt, fill: rgb("#1010a0"), weight: "bold", anchor: "west")
  tx(P(380, 432), "路径并不对称！！！", size: 8.28pt, fill: rgb("#1010a0"), weight: "bold", anchor: "west")
})
