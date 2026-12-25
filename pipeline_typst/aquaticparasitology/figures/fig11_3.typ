// 图 11.3 种群遗传结构（Yes / No）与空间尺度（km）的关系
// 纵轴 Spatial scale (km)，0–10000，线性刻度；横轴按淡水（Freshwater）与海洋（Marine）
// 各分 Yes / No 两类，给出均值圆点与误差棒（原图逐像素量取）。
// 数据：
//   淡水 Yes：均值约 2494 km，误差棒 466–780 px（约 459–4342 km）
//   淡水 No ：均值约 732 km，误差棒 707–805 px（约 136–1352 km）
//   海洋 Yes：均值约 7531 km，误差棒 149–270 px（约 6774–8275 km）
//   海洋 No ：均值约 3369 km，误差棒 458–638 px（约 2208–4442 km）
#set page(width: 11.0cm, height: 8.158cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 927
#let u = 11.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7pt, weight: "bold", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)

// 配色（取自原图像素）
#let red-fill = rgb(225, 105, 104)
#let red-line = rgb(226, 107, 111)
#let blue-fill = rgb(194, 231, 237)
#let blue-line = rgb(74, 90, 131)
#let rim = rgb(74, 85, 124)
#let axis-col = rgb(12, 14, 14)

#context canvas({
  draw.rect((0pt, 0pt), (11.0cm, -8.158cm), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 139.5
  let ax-y = 816.5
  draw.line(P(ax-x, 10), P(ax-x, ax-y), stroke: (paint: axis-col, thickness: 1.4pt))
  draw.line(P(138, ax-y), P(1246, ax-y), stroke: (paint: axis-col, thickness: 1.4pt))

  // 纵轴刻度标签（0–10000，步长 1000；映射 y = 816 - v*0.0806）
  for i in range(0, 11) {
    let v = i * 1000
    let yy = 816.5 - v * 0.0806
    T(114, yy, str(v), size: 6pt, anchor: "east")
  }
  // 纵轴标题（逆时针旋转 90°）
  T(24, 420, [空间尺度（km）], size: 8pt, ang: -90deg)

  // 横轴分类标签与标题
  T(323, 852, [是], size: 6.5pt)
  T(502, 852, [否], size: 6.5pt)
  T(880, 852, [是], size: 6.5pt)
  T(1060, 852, [否], size: 6.5pt)
  T(716, 895, [种群遗传结构？], size: 8pt)

  // 顶部两列标题
  T(405, 38, [淡水], size: 16pt)
  T(971, 38, [海洋], size: 16pt)

  // ---------- 数据点（误差棒 + 圆点） ----------
  let pt(cx, cy, y0, y1, fill, line-col) = {
    draw.line(P(cx, y0), P(cx, y1), stroke: (paint: line-col, thickness: 1.3pt))
    draw.circle(P(cx, cy), radius: 23 * u, fill: fill, stroke: (paint: rim, thickness: 1.4pt))
  }
  pt(322, 615.5, 466, 780, red-fill, red-line)     // 淡水 Yes
  pt(507, 756.5, 707, 805, blue-fill, blue-line)   // 淡水 No
  pt(881, 209.0, 149, 270, red-fill, red-line)     // 海洋 Yes
  pt(1070, 544.5, 458, 638, blue-fill, blue-line)  // 海洋 No
})
