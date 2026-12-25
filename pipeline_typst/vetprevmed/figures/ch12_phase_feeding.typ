// =====================================================================
// 图 ch12_phase_feeding —— 6 阶段与 2 阶段饲喂方案（SID 赖氨酸 % 随体重变化）
// 原图：ch12_phase_feeding.png（1033 × 516 px）
// 网格、刻度、红色/蓝色阶梯线与绿色需要量曲线均按原图像素位置量取。
// =====================================================================
#set page(width: 11cm, height: 516 / 1033 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 1033
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let red = rgb("#e02020")
#let blue = rgb("#3a3ab0")
#let green = rgb("#2a9d4a")

// 水平网格线 y 坐标（0.6..1.2）
#let grid-y = (25, 85, 145, 205, 265, 327, 385)
// X 轴刻度（45..225 lb）
#let xticks = (224, 310, 397, 483, 571, 657, 744, 830, 916)
#let xlabels = ("45", "65", "85", "105", "125", "145", "165", "185", "205", "225")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1033, 516), fill: white, stroke: none)

  // ============ 坐标轴与网格 ============
  for y in grid-y {
    draw.line(P(137, y), P(995, y), stroke: (paint: ink, thickness: 1.3pt))
  }
  // 纵轴
  draw.line(P(137, 25), P(137, 386), stroke: (paint: ink, thickness: 1.6pt))
  // 横轴
  draw.line(P(137, 386), P(995, 386), stroke: (paint: ink, thickness: 1.6pt))
  // Y 刻度与标签
  let ylabels = ("1.2", "1.1", "1.0", "0.9", "0.8", "0.7", "0.6")
  for (i, y) in grid-y.enumerate() {
    draw.line(P(127, y), P(137, y), stroke: (paint: ink, thickness: 1.4pt))
    draw.content(P(120, y), anchor: "east", text(size: 8.4pt, fill: ink)[#ylabels.at(i)])
  }
  // X 刻度与标签
  for (i, x) in xticks.enumerate() {
    draw.line(P(x, 386), P(x, 397), stroke: (paint: ink, thickness: 1.4pt))
    draw.content(P(x, 420), anchor: "center", text(size: 8.4pt, fill: ink)[#xlabels.at(i)])
  }
  // 纵轴标题（竖排）
  draw.content(P(42, 248), anchor: "center", text(size: 8.2pt, weight: "bold", fill: ink)[S#linebreak()I#linebreak()D#linebreak()赖#linebreak()氨#linebreak()酸#linebreak()%])
  // 横轴标题
  draw.content(P(516, 478), anchor: "center", text(size: 9pt, weight: "bold", fill: ink)[体重(磅)])

  // ============ 绿色曲线：SID 赖氨酸需要量 ============
  draw.catmull(
    P(180, 35), P(260, 128), P(340, 184), P(420, 225), P(500, 256),
    P(580, 281), P(660, 304), P(740, 322), P(820, 338), P(900, 352), P(960, 364),
    stroke: (paint: green, thickness: 2.4pt),
  )

  // ============ 红色阶梯线：6 阶段饲喂方案 ============
  let red-pts = (
    (146, 73), (246, 73), (246, 142), (325, 142), (325, 202), (444, 202),
    (444, 252), (574, 252), (574, 292), (744, 292), (744, 331), (922, 331),
  )
  draw.line(..red-pts.map(p => P(..p)), stroke: (paint: red, thickness: 2.2pt))

  // ============ 蓝色阶梯线：2 阶段饲喂方案 ============
  let blue-pts = ((146, 113), (525, 113), (525, 292), (922, 292))
  draw.line(..blue-pts.map(p => P(..p)), stroke: (paint: blue, thickness: 2.2pt))

  // ============ 方案标签 ============
  draw.content(P(366, 56), anchor: "center", text(size: 8.4pt, weight: "bold", fill: ink)[6 阶段饲喂方案])
  draw.content(P(612, 132), anchor: "center", text(size: 8.4pt, weight: "bold", fill: ink)[2 阶段饲喂方案])

  // ============ 图例框 ============
  draw.rect(P(195, 338), P(560, 380), fill: white, stroke: (paint: rgb("#888888"), thickness: 0.9pt))
  draw.line(P(214, 356), P(258, 356), stroke: (paint: green, thickness: 2.4pt))
  draw.content(P(266, 352), anchor: "west", text(size: 7.2pt, fill: ink)[SID 赖氨酸需要量])
})
