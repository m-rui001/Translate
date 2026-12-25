// =====================================================================
// 图 18.2 —— 49 种正极材料方案的可持续性评分与排序（CeTZ 手工重绘）
// 原图：figures/fig18.2.png（1384×1621 px）
// A：按层状氧化物/聚阴离子材料分组的 49 个方案得分（柱）及 Co、V、Mn 标记；
// B：同一组得分按从高到低排序后的柱状图（标注 SIB 与 LIB-LFP）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1384
#let H = 1621
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#2f5d99")
#let c-bar = rgb("#dedede")
#let c-bord = rgb("#8c8c8c")

// 49 个方案（按 1–49 编号）的评分（由原图柱高读取）
#let vals = (
  -0.95, -0.40, -0.38, -0.83, -0.60, -0.35, -0.10, -0.99, 0.36, 0.17,
  -0.10, 0.27, 0.21, 0.17, 0.63, 0.11, 0.08, -0.24, -0.08, 0.17,
  -0.77, -0.64, -0.34, -0.14, 0.06, -0.45, -0.09, 0.27, 0.23, 0.05,
  -0.77, -0.54, -0.03, 0.19, 0.21, 0.48, 0.44, 0.46, 0.58, -0.89,
  -0.62, 0.29, 0.64, 0.70, 0.74, 0.80, 0.70, 0.39, 0.90,
)

// 图 B 的排序（方案编号，从高到低）
#let order = (49, 46, 45, 47, 44, 43, 15, 39, 36, 38, 37, 48, 9, 42, 28, 12, 29, 35, 13, 34, 14, 20, 10, 16, 17, 25, 30, 33, 19, 27, 11, 7, 24, 18, 23, 6, 3, 2, 26, 32, 5, 41, 22, 21, 31, 4, 40, 1, 8)

// 坐标映射：y 方向零线 base、每单位 294 px
#let scale = 294.0
#let fmt(v) = {
  let a = calc.abs(v)
  let s = str(calc.round(a * 10))
  let lab = if a == 1.0 { "1" } else if a == 0.0 { "0" } else { "0," + s }
  if v < 0 { "−" + lab } else { lab }
}

// 绘制一组共用坐标轴（y 标签 + Values/Alternatives 轴标题）
#let axis-labels(base, ytitle-y) = {
  for k in range(21) {
    let v = 1.0 - k * 0.1
    let yy = base - v * scale
    draw.content(P(98, yy), text(size: 7.6pt, fmt(v)), anchor: "east")
  }
  draw.content(P(42, ytitle-y), text(size: 10.5pt, rotate(-90deg, reflow: true)[数值]), anchor: "center")
}

// 绘制标记：三角（Co）、实心圆（Vanadium）、空心圆（Mn）
#let tri(cx, cy) = {
  draw.line(P(cx - 10, cy + 9), P(cx + 10, cy + 9), P(cx, cy - 10), close: true, fill: c-blue, stroke: none)
}
#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 11 * u * 1cm, fill: c-blue, stroke: none)
#let ring(cx, cy) = draw.circle(P(cx, cy), radius: 8 * u * 1cm, fill: white, stroke: 1.8pt + c-blue)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(0, 2), P(1381, 1620), fill: none, stroke: 0.8pt)

  // ======================= 面板 A =======================
  draw.content(P(22, 22), text(size: 15pt)[A], anchor: "north-west")
  // 面板内浅灰边框
  draw.rect(P(59, 48), P(1324, 652), fill: none, stroke: 0.7pt + rgb("#dddddd"), radius: 4 * u * 1cm)

  // 标题与蓝色分隔线
  draw.content(P(450, 72), text(size: 13pt)[层状氧化物材料], anchor: "center")
  draw.content(P(1010, 72), text(size: 13pt)[聚阴离子材料], anchor: "center")
  draw.line(P(808, 28), P(808, 655), stroke: 2.2pt + rgb("#4f7fb8"))

  // 坐标轴标签
  let baseA = 348.5
  axis-labels(baseA, 350)
  draw.line(P(150, baseA), P(1300, baseA), stroke: 0.8pt)

  // 柱状图 A：49 个方案
  for i in range(49) {
    let cx = 170.5 + 22.375 * i
    let v = vals.at(i)
    let yv = baseA - v * scale
    draw.rect(P(cx - 6.5, calc.min(yv, baseA)), P(cx + 6.5, calc.max(yv, baseA)),
      fill: if v >= 0 { c-bar } else { rgb("#d2d2d2") }, stroke: 0.7pt + c-bord)
    draw.content(P(cx, 674), text(size: 6.2pt, str(i + 1)), anchor: "center")
  }
  draw.content(P(690, 704), text(size: 10.5pt)[方案], anchor: "center")

  // 元素标记（Co 三角、Vanadium 实心圆、Mn 空心圆）
  let cxof(i) = 170.5 + 22.375 * (i - 1)
  for (i, v) in ((1, -0.99), (2, -0.45), (4, -0.87), (5, -0.65), (8, -1.03), (21, -0.84), (22, -0.71)) {
    tri(cxof(i), baseA - v * scale)
  }
  for (i, v) in ((31, -0.82), (32, -0.60), (40, -0.96), (41, -0.69)) {
    dot(cxof(i), baseA - v * scale)
  }
  for (i, v) in ((9, 0.44), (10, 0.24), (11, 0.09), (12, 0.35), (13, 0.29), (14, 0.26), (15, 0.71), (16, 0.22), (17, 0.19)) {
    ring(cxof(i), baseA - v * scale)
  }

  // 图例
  tri(75, 748)
  draw.content(P(100, 748), text(size: 10.5pt)[Co], anchor: "west")
  dot(75, 790)
  draw.content(P(100, 790), text(size: 10.5pt)[钒], anchor: "west")
  ring(75, 832)
  draw.content(P(100, 832), text(size: 10.5pt)[Mn], anchor: "west")

  // ======================= 面板 B =======================
  draw.content(P(22, 902), text(size: 15pt)[B], anchor: "north-west")
  draw.rect(P(59, 922), P(1324, 1535), fill: none, stroke: 0.7pt + rgb("#dddddd"), radius: 4 * u * 1cm)

  let baseB = 1230.5
  axis-labels(baseB, 1230)
  draw.line(P(150, baseB), P(1300, baseB), stroke: 0.8pt)

  // 排序后的 49 根柱
  for j in range(49) {
    let cx = 170.5 + 23.1 * j
    let idx = order.at(j) - 1
    let v = vals.at(idx)
    let yv = baseB - v * scale
    draw.rect(P(cx - 7, calc.min(yv, baseB)), P(cx + 7, calc.max(yv, baseB)),
      fill: c-bar, stroke: 0.7pt + c-bord)
    draw.content(P(cx, 1558), text(size: 6.2pt, str(order.at(j))), anchor: "center")
  }
  draw.content(P(720, 1596), text(size: 10.5pt)[方案], anchor: "center")

  // 文字标注与箭头
  draw.content(P(445, 1320), text(size: 13pt)[SIB], anchor: "center")
  draw.content(P(750, 1112), text(size: 13pt)[LIB–LFP], anchor: "center")
  draw.line(P(765, 1142), P(765, 1200), stroke: 2.4pt + black, mark: (end: (symbol: ">", fill: black, scale: 1.6)))
})
