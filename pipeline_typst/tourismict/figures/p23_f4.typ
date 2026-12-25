// =====================================================================
// p23_f4 —— “城市”品牌目的地品牌向量的 3D 图（CeTZ 重绘）
// 原图：pipeline_typst/tourismict/figures/p23_f4.png（570×450 px）
// 三维坐标：hist. building 0–0.27、modern building 0–0.15、
// roads & traffic 0.018–0.058；9 个目的地以蓝点 + 标签标出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 570×450，宽 12.5 cm
#let u = 12.5 / 570
#set page(width: 12.5cm, height: 450 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#202020")
#let frame = rgb("#b8b8b8")
#let gridc = rgb("#d9d9d9")
#let blue = rgb("#3b4cc0")

// 三维投影参数（像素）：原点到各轴满量程的屏幕向量
#let o = (40.0, 372.0)
#let eA = (287.0, 39.0)
#let eB = (166.0, -88.0)
#let eC = (0.0, -203.0)

#let proj(a, b, c) = {
  let ta = a / 0.27
  let tb = b / 0.15
  let tc = (c - 0.018) / 0.040
  (o.at(0) + ta * eA.at(0) + tb * eB.at(0) + tc * eC.at(0),
   o.at(1) + ta * eA.at(1) + tb * eB.at(1) + tc * eC.at(1))
}

#let seg(p1, p2, col: gridc, w: 0.7) = {
  let (x1, y1) = proj(..p1)
  let (x2, y2) = proj(..p2)
  draw.line(P(x1, y1), P(x2, y2), stroke: w * 1pt + col)
}

// 散点：(hist, modern, roads, 标签, dx, dy, anchor)
#let pts = (
  (0.006, 0.010, 0.0470, "bali", 4, -4, "west"),
  (0.104, 0.032, 0.0500, "new orleans", 4, -4, "west"),
  (0.070, 0.020, 0.0440, "dubai", -6, 8, "south-east"),
  (0.132, 0.040, 0.0410, "new york", 4, 4, "west"),
  (0.005, 0.006, 0.0250, "maldives", 6, 4, "west"),
  (0.043, 0.015, 0.0230, "marrakesh", 4, 8, "north-west"),
  (0.205, 0.100, 0.0270, "paris", 4, -4, "west"),
  (0.011, 0.002, 0.0190, "bora bora", 4, -6, "west"),
  (0.142, 0.040, 0.0195, "dubrovnik", -4, -12, "south-east"),
)

#context canvas({
  draw.rect(P(0, 0), P(570, 450), fill: white, stroke: none)

  // 网格：底面（roads=0.018）
  for a in (0.05, 0.10, 0.15, 0.20, 0.25) {
    seg((a, 0.0, 0.018), (a, 0.15, 0.018))
  }
  for b in (0.02, 0.04, 0.06, 0.08, 0.10, 0.12, 0.14) {
    seg((0.0, b, 0.018), (0.27, b, 0.018))
  }
  // 背面（modern=0.15）
  for a in (0.0, 0.05, 0.10, 0.15, 0.20, 0.25, 0.27) {
    seg((a, 0.15, 0.018), (a, 0.15, 0.058))
  }
  for c in (0.020, 0.025, 0.030, 0.035, 0.040, 0.045, 0.050, 0.055) {
    seg((0.0, 0.15, c), (0.27, 0.15, c))
  }
  // 左面（hist=0.0）
  for b in (0.02, 0.04, 0.06, 0.08, 0.10, 0.12, 0.14) {
    seg((0.0, b, 0.018), (0.0, b, 0.058))
  }
  for c in (0.020, 0.025, 0.030, 0.035, 0.040, 0.045, 0.050, 0.055) {
    seg((0.0, 0.0, c), (0.0, 0.15, c))
  }
  // 外框
  let edges = (
    ((0.0, 0.0, 0.018), (0.27, 0.0, 0.018)),
    ((0.27, 0.0, 0.018), (0.27, 0.15, 0.018)),
    ((0.27, 0.15, 0.018), (0.0, 0.15, 0.018)),
    ((0.0, 0.15, 0.018), (0.0, 0.0, 0.018)),
    ((0.0, 0.0, 0.018), (0.0, 0.0, 0.058)),
    ((0.27, 0.0, 0.018), (0.27, 0.0, 0.058)),
    ((0.27, 0.15, 0.018), (0.27, 0.15, 0.058)),
    ((0.0, 0.15, 0.018), (0.0, 0.15, 0.058)),
    ((0.0, 0.0, 0.058), (0.27, 0.0, 0.058)),
    ((0.27, 0.0, 0.058), (0.27, 0.15, 0.058)),
    ((0.27, 0.15, 0.058), (0.0, 0.15, 0.058)),
    ((0.0, 0.15, 0.058), (0.0, 0.0, 0.058)),
  )
  for (p1, p2) in edges { seg(p1, p2, col: frame, w: 1.0) }

  // hist. building 轴刻度与标题
  for (a, lab) in ((0.0, "0.00"), (0.05, "0.05"), (0.10, "0.10"), (0.15, "0.15"), (0.20, "0.20"), (0.25, "0.25")) {
    let (px, py) = proj(a, 0.0, 0.018)
    draw.content(P(px - 2, py + 10), anchor: "north-east", text(size: 6.4pt, fill: ink, lab))
  }
  draw.content(P(165, 415), anchor: "center", text(size: 7.2pt, fill: ink, rotate(12deg, reflow: true)[hist. building]))
  // modern building 轴刻度与标题
  for (b, lab) in ((0.0, "0.00"), (0.02, "0.02"), (0.04, "0.04"), (0.06, "0.06"), (0.08, "0.08"), (0.10, "0.10"), (0.12, "0.12"), (0.14, "0.14")) {
    let (px, py) = proj(0.27, b, 0.018)
    draw.content(P(px + 5, py + 3), anchor: "north-west", text(size: 6.4pt, fill: ink, lab))
  }
  draw.content(P(470, 385), anchor: "center", text(size: 7.2pt, fill: ink, rotate(-28deg, reflow: true)[modern building]))
  // roads & traffic 轴刻度与标题
  for (c, lab) in ((0.020, "0.020"), (0.025, "0.025"), (0.030, "0.030"), (0.035, "0.035"), (0.040, "0.040"), (0.045, "0.045"), (0.050, "0.050"), (0.055, "0.055")) {
    let (px, py) = proj(0.27, 0.15, c)
    draw.content(P(px + 5, py), anchor: "west", text(size: 6.4pt, fill: ink, lab))
  }
  draw.content(P(548, 220), anchor: "center", text(size: 7.2pt, fill: ink, rotate(-90deg, reflow: true)[roads &amp; traffic]))

  // 数据点与标签
  for (a, b, c, name, dx, dy, anc) in pts {
    let (px, py) = proj(a, b, c)
    draw.circle(P(px, py), radius: 3.2 * u, fill: blue, stroke: none)
    draw.content(P(px + dx, py + dy), anchor: anc, text(size: 9.4pt, fill: ink, name))
  }
})
