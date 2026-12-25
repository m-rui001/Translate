// =====================================================================
// p23_f2 —— “海滨”品牌目的地品牌向量的 3D 图（CeTZ 重绘）
// 原图：pipeline_typst/tourismict/figures/p23_f2.png（571×440 px）
// 三维坐标：beach 0.03–0.27、water 0–0.65、trees 0–0.027；
// 底面/背面/左侧面带浅灰网格，9 个目的地以蓝点 + 标签标出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 571×440，宽 12.5 cm
#let u = 12.5 / 571
#set page(width: 12.5cm, height: 440 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#202020")
#let frame = rgb("#b8b8b8")
#let gridc = rgb("#d9d9d9")
#let blue = rgb("#3b4cc0")

// 三维投影：o 为 (beach_min, water_min, trees_min) 对应的屏幕点；
// eA / eB / eC 分别为三个坐标轴满量程的屏幕向量（像素）
#let o = (53.0, 240.0)
#let eA = (234.0, -3.0)
#let eB = (106.0, -37.0)
#let eC = (0.0, -153.0)

#let proj(a, b, c) = {
  let ta = (a - 0.03) / 0.24
  let tb = b / 0.65
  let tc = c / 0.027
  (o.at(0) + ta * eA.at(0) + tb * eB.at(0) + tc * eC.at(0),
   o.at(1) + ta * eA.at(1) + tb * eB.at(1) + tc * eC.at(1))
}

// 画一条三维空间中的直线（起点终点均为数据坐标）
#let seg(p1, p2, col: gridc, w: 0.7) = {
  let (x1, y1) = proj(..p1)
  let (x2, y2) = proj(..p2)
  draw.line(P(x1, y1), P(x2, y2), stroke: w * 1pt + col)
}

// 散点：(beach, water, trees, 标签, dx, dy, anchor)
#let pts = (
  (0.110, 0.16, 0.0230, "bali", 6, -4, "west"),
  (0.045, 0.10, 0.0180, "new orleans", 4, -4, "west"),
  (0.120, 0.13, 0.0165, "dubrovnik", 4, 12, "south-west"),
  (0.090, 0.19, 0.0128, "new york", -4, -12, "north-east"),
  (0.085, 0.18, 0.0105, "marrakesh", -4, 12, "south-east"),
  (0.080, 0.10, 0.0070, "dubai", 4, -4, "west"),
  (0.055, 0.08, 0.0040, "paris", -4, -4, "east"),
  (0.240, 0.58, 0.0108, "maldives", -8, -8, "south-east"),
  (0.235, 0.56, 0.0102, "bora bora", -8, 14, "south-east"),
)

#context canvas({
  draw.rect(P(0, 0), P(571, 440), fill: white, stroke: none)

  // 网格：底面（trees=0）
  for a in (0.05, 0.10, 0.15, 0.20, 0.25) {
    seg((a, 0.0, 0.0), (a, 0.65, 0.0))
  }
  for b in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    seg((0.03, b, 0.0), (0.27, b, 0.0))
  }
  // 背面（water=0.65）
  for a in (0.03, 0.05, 0.10, 0.15, 0.20, 0.25, 0.27) {
    seg((a, 0.65, 0.0), (a, 0.65, 0.027))
  }
  for c in (0.005, 0.010, 0.015, 0.020, 0.025) {
    seg((0.03, 0.65, c), (0.27, 0.65, c))
  }
  // 左面（beach=0.03）
  for b in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    seg((0.03, b, 0.0), (0.03, b, 0.027))
  }
  for c in (0.005, 0.010, 0.015, 0.020, 0.025) {
    seg((0.03, 0.0, c), (0.03, 0.65, c))
  }
  // 三维盒外框
  let box-edges = (
    ((0.03, 0.0, 0.0), (0.27, 0.0, 0.0)),
    ((0.27, 0.0, 0.0), (0.27, 0.65, 0.0)),
    ((0.27, 0.65, 0.0), (0.03, 0.65, 0.0)),
    ((0.03, 0.65, 0.0), (0.03, 0.0, 0.0)),
    ((0.03, 0.0, 0.0), (0.03, 0.0, 0.027)),
    ((0.27, 0.0, 0.0), (0.27, 0.0, 0.027)),
    ((0.27, 0.65, 0.0), (0.27, 0.65, 0.027)),
    ((0.03, 0.65, 0.0), (0.03, 0.65, 0.027)),
    ((0.03, 0.0, 0.027), (0.27, 0.0, 0.027)),
    ((0.27, 0.0, 0.027), (0.27, 0.65, 0.027)),
    ((0.27, 0.65, 0.027), (0.03, 0.65, 0.027)),
    ((0.03, 0.65, 0.027), (0.03, 0.0, 0.027)),
  )
  for (p1, p2) in box-edges { seg(p1, p2, col: frame, w: 1.0) }

  // 刻度标签：beach（底面前缘）
  for a in (0.05, 0.10, 0.15, 0.20, 0.25) {
    let (px, py) = proj(a, 0.0, 0.0)
    draw.content(P(px - 4, py + 9), anchor: "north-east", text(size: 6.4pt, fill: ink, str(a)))
  }
  draw.content(P(212, 282), anchor: "center", text(size: 7.2pt, fill: ink, "beach"))
  // water（底面右缘）
  for b in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    let (px, py) = proj(0.27, b, 0.0)
    draw.content(P(px + 4, py + 6), anchor: "north-west", text(size: 6.4pt, fill: ink, str(b)))
  }
  draw.content(P(395, 252), anchor: "center", text(size: 7.2pt, fill: ink, rotate(30deg, reflow: true)[water]))
  // trees（右侧竖轴）
  for (c, lab) in ((0.005, "0.005"), (0.010, "0.010"), (0.015, "0.015"), (0.020, "0.020"), (0.025, "0.025")) {
    let (px, py) = proj(0.27, 0.65, c)
    draw.content(P(px + 5, py), anchor: "west", text(size: 6.4pt, fill: ink, lab))
  }
  draw.content(P(548, 150), anchor: "center", text(size: 7.2pt, fill: ink, rotate(-90deg, reflow: true)[trees]))

  // 数据点与标签
  for (a, b, c, name, dx, dy, anc) in pts {
    let (px, py) = proj(a, b, c)
    draw.circle(P(px, py), radius: 3.2 * u, fill: blue, stroke: none)
    draw.content(P(px + dx, py + dy), anchor: anc, text(size: 9.2pt, fill: ink, name))
  }
})
