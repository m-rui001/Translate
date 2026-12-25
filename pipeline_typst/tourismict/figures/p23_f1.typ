// =====================================================================
// p23_f1 —— 目的地品牌向量的 2D 可视化（CeTZ 重绘）
// 原图：pipeline_typst/tourismict/figures/p23_f1.png（758×456 px）
// 散点图：横轴 -200..300（步长 100），纵轴 -50..250（步长 50）；
// 9 个目的地以圆点标出并附英文名，坐标按原图位置量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 758×456，宽 14 cm
#let u = 14 / 758
#set page(width: 14cm, height: 456 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#202020")
#let frame = rgb("#bdbdbd")
#let gridc = rgb("#e4e4e4")

// 绘图区像素范围
#let X0 = 101.0
#let X1 = 676.0
#let YT = 11.0
#let YB = 386.0

// 数据坐标 → 像素坐标
#let D(x, y) = (X0 + (x + 200) / 500 * (X1 - X0), YB - (y + 50) / 300 * (YB - YT))

// 点：(x, y, 名称, 标签 dx, dy, anchor)
#let pts = (
  (-95, 252, "new york", 0, -20, "south"),
  (55, 244, "dubai", 0, -20, "south"),
  (-197, 152, "new orleans", 0, -20, "south"),
  (-83, 136, "marrakesh", 0, -20, "south"),
  (27, 130, "bali", 0, -20, "south"),
  (-188, 15, "paris", -8, 2, "east"),
  (55, 13, "dubrovnik", 0, -20, "south"),
  (283, 8, "bora bora", -10, 0, "east"),
  (228, -30, "maldives", 0, -20, "south"),
)

#context canvas({
  draw.rect(P(0, 0), P(758, 456), fill: white, stroke: none)

  // 网格与刻度
  for xv in (-200, -100, 0, 100, 200, 300) {
    let (px, _) = D(xv, 0)
    draw.line(P(px, YT), P(px, YB), stroke: 0.6pt + gridc)
    draw.content(P(px, YB + 14), anchor: "center", text(size: 6.6pt, fill: ink, str(xv)))
  }
  for yv in (-50, 0, 50, 100, 150, 200, 250) {
    let (_, py) = D(0, yv)
    draw.line(P(X0, py), P(X1, py), stroke: 0.6pt + gridc)
    draw.content(P(X0 - 8, py), anchor: "east", text(size: 6.6pt, fill: ink, str(yv)))
  }
  // 外框
  draw.rect(P(X0, YT), P(X1, YB), fill: none, stroke: 1pt + frame)

  // 散点与标签
  for (x, y, name, dx, dy, anc) in pts {
    let (px, py) = D(x, y)
    draw.circle(P(px, py), radius: 4.2 * u, fill: rgb("#7f7f7f"), stroke: none)
    draw.content(P(px + dx, py + dy), anchor: anc,
      text(size: 7.4pt, fill: ink, name))
  }
})
