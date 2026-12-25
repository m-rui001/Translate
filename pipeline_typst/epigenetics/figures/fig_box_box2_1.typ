// 图 Box 2.1：DNase I 超敏感位点检测——激素诱导/撤除实验的 Southern 印迹示意
#set page(width: 13cm, height: (13 * 754 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 754
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let band = rgb("#3c3c3c")
#let lb = rgb("#b9c6dc")   // 外部浅蓝底

// 文字
#let t(x, y, s, size: 4.7pt, col: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: anchor)
}
// 印迹带（圆角矩形，模拟条带）
#let blot(x, y, w, h, col: band) = {
  draw.rect(P(x, y - h / 2), P(x + w, y + h / 2), radius: 4 * u, fill: col, stroke: none)
}
// 实心粗箭头
#let arrow(x1, y1, x2, y2, lw: 2.6pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: 1.3, fill: ink))
}
// DNase 三角形（灰度渐变示意）
#let dnase(x) = {
  draw.line(P(x - 58, 178), P(x + 62, 178), P(x + 62, 138), close: true, fill: rgb("#c8c8c8"), stroke: none)
  t(x + 6, 170, "DNase", size: 5.6pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上下浅蓝带
  draw.rect(P(0, 0), P(W, 28), fill: lb, stroke: none)
  draw.rect(P(0, 702), P(W, H), fill: lb, stroke: none)
  // 左侧蓝色竖条
  draw.rect(P(20, 0), P(52, H), fill: rgb("#4a90d9"), stroke: none)

  // ================= 标题行：激素处理条件 =================
  t(300, 92, "激素：", size: 6.5pt, weight: "bold")
  t(505, 92, "未诱导", size: 6.5pt)
  t(700, 92, "诱导", size: 6.5pt)
  t(900, 92, "撤除", size: 6.5pt)

  // DNase 三角
  dnase(515)
  dnase(680)
  dnase(850)

  // ================= 电泳框与条带 =================
  draw.rect(P(402, 182), P(1006, 556), fill: rgb("#f8f8f8"), stroke: 1.6pt + ink)
  // 顶部：未切割的高分子量带（三组）
  blot(410, 206, 165, 22)
  blot(608, 202, 62, 22)
  blot(672, 202, 54, 22)
  blot(822, 206, 68, 22)
  blot(896, 204, 96, 22)
  // 增强子带（约 2.5 kb，仅诱导组明显）
  blot(644, 262, 38, 18)
  blot(690, 262, 38, 18)
  blot(848, 262, 20, 9, col: rgb("#6a6a6a"))
  blot(875, 264, 12, 8, col: rgb("#8a8a8a"))
  // 约 1.0 kb 带
  blot(505, 384, 34, 14, col: rgb("#4a4a4a"))
  blot(544, 386, 22, 9, col: rgb("#777777"))
  blot(962, 386, 26, 16)
  // 启动子区带（约 500 bp）
  blot(500, 512, 34, 16, col: rgb("#4a4a4a"))
  blot(538, 512, 30, 18)
  blot(748, 508, 28, 10, col: rgb("#555555"))
  blot(806, 508, 22, 10, col: rgb("#666666"))
  blot(845, 505, 14, 26, col: rgb("#555555"))
  blot(962, 512, 32, 30)
  blot(940, 510, 16, 16, col: rgb("#555555"))

  // ================= 左侧说明 =================
  t(310, 358, "DNase I", size: 6.5pt)
  t(310, 392, "超敏感", size: 6.5pt)
  t(310, 426, "位点", size: 6.5pt)

  // ================= 右侧注释与箭头 =================
  // 激素诱导增强子
  t(1130, 248, "激素诱导", size: 6.0pt)
  t(1130, 282, "增强子", size: 6.0pt)
  arrow(1062, 262, 1012, 262, lw: 2.6pt)
  arrow(1228, 262, 1278, 262, lw: 2.6pt)
  // 大小标记
  t(1315, 278, "−2.5 kb", size: 6.5pt, anchor: "west")
  t(1315, 378, "−1.0 kb", size: 6.5pt, anchor: "west")
  // 1.0 kb 行箭头
  arrow(1062, 372, 1012, 372, lw: 2.6pt)
  arrow(1228, 372, 1278, 372, lw: 2.6pt)

  // 启动子行
  arrow(1062, 498, 1012, 498, lw: 2.6pt)
  arrow(1062, 522, 1012, 522, lw: 2.6pt)
  t(1140, 505, "启动子", size: 6.0pt)
  arrow(1228, 498, 1278, 498, lw: 2.6pt)
  arrow(1228, 522, 1278, 522, lw: 2.6pt)

  // 转录起始位点垂直示意条（上灰条 + 下箭头）
  draw.rect(P(1272, 150), P(1284, 560), fill: rgb("#9a9a9a"), stroke: none)
  draw.line(P(1260, 560), P(1296, 560), P(1278, 630), close: true, fill: rgb("#9a9a9a"), stroke: none)
  t(1318, 520, "+1", size: 6.5pt, anchor: "west")
  t(1278, 675, "TAT 基因", size: 7.3pt, weight: "bold")
})
