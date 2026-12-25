// =====================================================================
// 图 11.4 —— 变速度平流半拉格朗日格式示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig11.4.png（1027×542 px）
//
// 画面要素：
//   * 蓝色曲线为到达格点 (j, n+1) 的真实轨迹，红色直线为近似轨迹；
//   * A、A' 位于 n-1 时间层，B 位于 n 时间层，C 为到达点；
//   * 绿色双向箭头标出插值系数 α、p、q 对应的格点距离；
//   * 竖直/水平双向箭头标出 Δt 与 Δx。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1027
#let H = 542
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#1f8a3b")

#let traj = (
    (256, 330), (274, 318), (292, 308), (310, 296), (328, 288), (346, 280),
    (364, 273), (382, 268), (400, 262), (418, 259), (436, 256), (454, 254),
    (472, 252), (490, 250), (508, 248), (526, 246), (544, 244), (562, 241),
    (580, 238), (598, 234), (616, 229), (634, 224), (652, 216), (670, 210),
    (688, 202), (706, 192), (724, 184), (742, 172), (760, 162), (778, 152),
    (796, 142), (814, 130), (832, 118), (850, 106), (868, 93), (886, 86),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 时空网格 ----
  for x in (88, 203, 317, 432, 547, 662, 777, 892, 1007) {
    draw.line(P(x, 76), P(x, 489), stroke: 1.3pt + c-ink)
  }
  for y in (76, 214, 351, 489) {
    draw.line(P(88, y), P(1007, y), stroke: 1.3pt + c-ink)
  }

  // ---- 近似轨迹：红色直线 A' → C ----
  draw.line(P(265, 351), P(880, 80), stroke: 1.4pt + c-red)

  // ---- 真实轨迹：蓝色曲线 A → B → C ----
  draw.line(..traj.map(((x, y)) => P(x, y)), stroke: 1.5pt + c-blue)

  // ---- 绿色双向箭头：α、p、q ----
  draw.line(P(566, 234), P(662, 234), stroke: 1.4pt + c-green,
    mark: (start: (symbol: ">", fill: c-green), end: (symbol: ">", fill: c-green)))
  draw.line(P(662, 234), P(890, 234), stroke: 1.4pt + c-green,
    mark: (start: (symbol: ">", fill: c-green), end: (symbol: ">", fill: c-green)))
  draw.line(P(286, 351), P(892, 351), stroke: 1.4pt + c-green,
    mark: (start: (symbol: ">", fill: c-green), end: (symbol: ">", fill: c-green)))

  // ---- 关键点 ----
  draw.circle(P(230, 351), radius: 6.5 * u, fill: c-blue, stroke: none)
  draw.circle(P(265, 351), radius: 6.5 * u, fill: c-red, stroke: none)
  draw.circle(P(562, 238), radius: 6.5 * u, fill: c-red, stroke: none)
  draw.circle(P(880, 80), radius: 7 * u, fill: c-ink, stroke: none)

  // ---- Δt 竖直箭头 ----
  draw.line(P(157, 82), P(157, 210), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(120, 148), text(size: 12pt)[$Delta t$])
  // ---- Δx 水平箭头 ----
  draw.line(P(896, 455), P(1003, 455), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(952, 476), text(size: 12pt)[$Delta x$])

  // ---- 文字标注 ----
  draw.content(P(222, 328), text(size: 13pt, fill: c-blue)[$A$])
  draw.content(P(290, 338), text(size: 13pt, fill: c-red)[$A'$])
  draw.content(P(565, 262), text(size: 13pt, fill: c-red)[$B$])
  draw.content(P(875, 108), text(size: 14pt)[$C$])
  draw.content(P(572, 190), text(size: 13pt, fill: c-red)[$u_*^n$])
  draw.content(P(290, 382), text(size: 12pt, fill: c-red)[$F_*^(n-1)$])
  draw.content(P(888, 30), text(size: 14pt)[$F_j^(n+1)$])
  draw.content(P(598, 208), text(size: 14pt, fill: c-green)[$alpha$])
  draw.content(P(752, 254), text(size: 14pt, fill: c-green)[$p$])
  draw.content(P(605, 370), text(size: 14pt, fill: c-green)[$q$])
  draw.content(P(48, 76), text(size: 13pt)[$n + 1$], anchor: "east")
  draw.content(P(48, 214), text(size: 13pt)[$n$], anchor: "east")
  draw.content(P(48, 351), text(size: 13pt)[$n - 1$], anchor: "east")
  draw.content(P(203, 512), text(size: 12pt)[$j - q - 1$])
  draw.content(P(317, 512), text(size: 12pt)[$j - q$])
  draw.content(P(547, 512), text(size: 12pt)[$j - p - 1$])
  draw.content(P(662, 512), text(size: 12pt)[$j - p$])
  draw.content(P(892, 512), text(size: 12pt)[$j$])
})
