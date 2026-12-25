// =====================================================================
// 图 6.3 —— 中/长途运输与中/重型车辆的四象限使用频率及平均电池容量
// 原图：figures/fig6.3.png（1382×1025 px）
// 横轴：续驶里程/日行驶里程（以 400 km 为界）；纵轴：车辆总重（以 12 t 为界）。
// 圆点面积表示使用频率（%），四个象限标注平均电池容量（kWh）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 1025
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-bg = rgb("#f2f1e8")
#let c-blue = rgb("#3e4d8c")
#let c-green = rgb("#2e9a3e")
#let c-truck = rgb("#2f3e46")

// 电池 + 插头图标：位置 (x, y) 为电池主体左上角，s 为缩放
#let battery-icon(x, y, s: 1, col: c-green) = {
  let w = 58 * s
  let h = 76 * s
  // 电池主体（圆角矩形）
  draw.rect(P(x, y), P(x + w, y + h), fill: none, stroke: 2.2pt + col, radius: 7 * s * u * 1cm)
  // 电池正极帽
  draw.rect(P(x + 18 * s, y - 9 * s), P(x + 40 * s, y), fill: col, stroke: none, radius: 3 * s * u * 1cm)
  // 闪电标志
  draw.line(P(x + 33 * s, y + 16 * s), P(x + 21 * s, y + 40 * s), stroke: 2.2pt + col)
  draw.line(P(x + 21 * s, y + 40 * s), P(x + 35 * s, y + 40 * s), stroke: 2.2pt + col)
  draw.line(P(x + 35 * s, y + 40 * s), P(x + 25 * s, y + 62 * s), stroke: 2.2pt + col)
  // 插头与线缆（在电池左侧）
  draw.line(P(x - 16 * s, y + 30 * s), P(x, y + 30 * s), stroke: 2.2pt + col)
  draw.rect(P(x - 34 * s, y + 14 * s), P(x - 16 * s, y + 38 * s), fill: none, stroke: 2.2pt + col, radius: 3 * s * u * 1cm)
  draw.line(P(x - 31 * s, y + 14 * s), P(x - 28 * s, y + 2 * s), stroke: 2.2pt + col)
  draw.line(P(x - 22 * s, y + 14 * s), P(x - 19 * s, y + 2 * s), stroke: 2.2pt + col)
}

// 卡车图标（简化线稿）：x、y 为车厢左上角，w 为整车长度
#let truck(x, y, w: 1, col: c-truck) = {
  // 货厢
  draw.rect(P(x, y), P(x + 0.62 * w, y + 0.60 * w), fill: none, stroke: 3pt + col, radius: 2 * u * 1cm)
  // 驾驶室
  draw.line(P(x + 0.62 * w, y + 0.10 * w), P(x + 0.80 * w, y + 0.10 * w), stroke: 3pt + col)
  draw.line(P(x + 0.80 * w, y + 0.10 * w), P(x + 0.88 * w, y + 0.28 * w), stroke: 3pt + col)
  draw.line(P(x + 0.88 * w, y + 0.28 * w), P(x + w, y + 0.28 * w), stroke: 3pt + col)
  draw.line(P(x + w, y + 0.28 * w), P(x + w, y + 0.60 * w), stroke: 3pt + col)
  draw.line(P(x + 0.62 * w, y + 0.60 * w), P(x + w, y + 0.60 * w), stroke: 3pt + col)
  // 车窗
  draw.rect(P(x + 0.66 * w, y + 0.17 * w), P(x + 0.80 * w, y + 0.33 * w), fill: none, stroke: 2pt + col)
  // 车轮
  draw.circle(P(x + 0.16 * w, y + 0.68 * w), radius: 0.09 * w * u * 1cm, fill: white, stroke: 3pt + col)
  draw.circle(P(x + 0.42 * w, y + 0.68 * w), radius: 0.09 * w * u * 1cm, fill: white, stroke: 3pt + col)
  draw.circle(P(x + 0.86 * w, y + 0.68 * w), radius: 0.09 * w * u * 1cm, fill: white, stroke: 3pt + col)
}

// 路径示意图（A→B 的弯曲折线）
#let route(x, y) = {
  let pts = (P(x, y), P(x + 22, y + 30), P(x + 48, y - 8), P(x + 70, y + 30), P(x + 92, y - 8), P(x + 112, y + 30))
  draw.catmull(..pts, fill: none, stroke: 2pt)
  draw.content(P(x - 6, y + 34), text(size: 7.6pt)[A], anchor: "east")
  draw.content(P(x + 118, y - 30), text(size: 7.6pt)[B], anchor: "west")
}

#context canvas({
  // 白色外边框 + 浅色圆角底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, 880), fill: c-bg, stroke: none, radius: 14 * u * 1cm)

  // ---------------- 坐标轴 ----------------
  // 纵轴（向上箭头）
  draw.line(P(250, 738), P(250, 24), stroke: 2pt, mark: (end: (symbol: ">", fill: black, scale: 0.8)))
  // 横轴（向右箭头）
  draw.line(P(250, 738), P(1072, 738), stroke: 2pt, mark: (end: (symbol: ">", fill: black, scale: 0.8)))
  // 象限分隔细线
  draw.line(P(632, 88), P(632, 738), stroke: 1pt + rgb("#555555"))
  draw.line(P(250, 412), P(986, 412), stroke: 1pt + rgb("#555555"))
  // 刻度：12 t 与 400 km
  draw.line(P(242, 412), P(250, 412), stroke: 2pt)
  draw.line(P(632, 730), P(632, 738), stroke: 2pt)

  // 轴标题与刻度
  draw.content(P(130, 48), text(size: 10.3pt)[车辆总重], anchor: "center")
  draw.content(P(220, 412), text(size: 8.4pt)[12 t], anchor: "east")
  draw.content(P(226, 742), text(size: 8.4pt)[0], anchor: "east")
  draw.content(P(632, 792), text(size: 8.4pt)[400 km], anchor: "center")
  draw.content(P(1078, 742), text(size: 9.5pt)[续驶里程 / 日行驶里程], anchor: "west")

  // ---------------- 四个象限的数据圆点 ----------------
  // 深蓝圆点：面积与使用频率对应；文字为百分比（原文使用逗号作小数点）
  draw.circle(P(525, 305), radius: 65 * u * 1cm, fill: c-blue, stroke: none)
  draw.content(P(392, 326), text(size: 10.6pt, fill: c-blue, weight: "bold")[54,6 %], anchor: "center")
  draw.circle(P(733, 318), radius: 40 * u * 1cm, fill: c-blue, stroke: none)
  draw.content(P(822, 332), text(size: 10.6pt, fill: c-blue, weight: "bold")[23,4 %], anchor: "center")
  draw.circle(P(560, 490), radius: 30 * u * 1cm, fill: c-blue, stroke: none)
  draw.content(P(448, 496), text(size: 10.6pt, fill: c-blue, weight: "bold")[15,4 %], anchor: "center")
  draw.circle(P(733, 487), radius: 23 * u * 1cm, fill: c-blue, stroke: none)
  draw.content(P(790, 496), text(size: 10.6pt, fill: c-blue, weight: "bold")[6,5 %], anchor: "center")

  // ---------------- 四象限电池容量图标与文字 ----------------
  battery-icon(370, 100, s: 1.0)
  draw.content(P(450, 138), text(size: 9.9pt, fill: c-green, weight: "bold")[228 kWh], anchor: "west")
  battery-icon(734, 100, s: 1.0)
  draw.content(P(815, 138), text(size: 9.9pt, fill: c-green, weight: "bold")[655 kWh], anchor: "west")
  battery-icon(370, 632, s: 0.72)
  draw.content(P(424, 666), text(size: 9.9pt, fill: c-green, weight: "bold")[130 kWh], anchor: "west")
  battery-icon(730, 632, s: 0.72, col: rgb("#6fae6f"))
  draw.content(P(785, 666), text(size: 9.9pt, fill: rgb("#6fae6f"), weight: "bold")[373 kWh#super[4]], anchor: "west")

  // ---------------- 右上角图例 ----------------
  battery-icon(1088, 100, s: 0.55)
  draw.content(P(1155, 108), text(size: 9.1pt)[平均电池容量], anchor: "west")
  draw.circle(P(1095, 196), radius: 18 * u * 1cm, fill: c-blue, stroke: none)
  draw.content(P(1155, 196), text(size: 9.1pt)[使用频率], anchor: "west")

  // ---------------- 左侧两类车辆图标 ----------------
  truck(30, 212, w: 150)
  truck(108, 600, w: 96)

  // ---------------- 底部路径示意图 ----------------
  route(340, 790)
  route(818, 790)

  // ---------------- 底部说明文字 ----------------
  draw.content(P(62, 895), text(size: 9.1pt)[中长途（最高 400 公里）与长途运输的占比及其在], anchor: "north-west")
  draw.content(P(62, 932), text(size: 9.1pt)[中型（12 吨以下）与重型（12 吨以上）车辆上的分布快照。各象限的电池], anchor: "north-west")
  draw.content(P(62, 969), text(size: 9.1pt)[容量均根据制造商数据取平均值。], anchor: "north-west")
})
