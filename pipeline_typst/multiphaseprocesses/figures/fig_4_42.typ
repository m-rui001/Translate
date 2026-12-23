// =====================================================================
// 图 4.42 —— 连续中试装置催化剂循环流中的水质量分数（有无 OSN 脱除联产物对比）
// 原图：work/scratch/audit/orig_p269.png（裁剪自原书 p.233）
//
// 横轴：时间 / h（0–75）；纵轴：水质量分数 / %（0–20）。
// 红色菱形：催化剂循环流（无膜，取自文献 [39]）；
// 灰色圆点：催化剂循环流（本工作，陶瓷膜 OSN）；
// 白色三角：渗透液（本工作）。
// 坐标沿用原图像素比例，由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1000
#let H = 720
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图坐标 → 画布坐标（y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 绘图区边界（像素坐标）
#let x0 = 150
#let x1 = 930
#let y0 = 640 // 纵轴 0
#let y1 = 60  // 纵轴 20

// 数据坐标 → 绘图区像素坐标
#let px(t) = x0 + (t / 75) * (x1 - x0)
#let py(w) = y0 - (w / 20) * (y0 - y1)

#let ink = rgb("#111111")
#let red = rgb("#E41A1C")
#let grey = rgb("#8C8C8C")

#let ax = stroke(paint: ink, thickness: 1.1pt)
#let tick = stroke(paint: ink, thickness: 0.8pt)

#let diamond(cx, cy, r) = draw.line(
  P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true,
  fill: red, stroke: stroke(paint: ink, thickness: 0.7pt),
)
#let circle(cx, cy, r) = draw.circle(
  P(cx, cy), radius: r * u, fill: grey, stroke: stroke(paint: ink, thickness: 0.7pt),
)
#let triangle(cx, cy, r) = draw.line(
  P(cx, cy - r), P(cx + r, cy + r), P(cx - r, cy + r), close: true,
  fill: white, stroke: stroke(paint: ink, thickness: 0.7pt),
)

#canvas({
  // 坐标轴
  draw.line(P(x0, y0), P(x1, y0), stroke: ax)
  draw.line(P(x0, y0), P(x0, y1), stroke: ax)
  draw.line(P(x1, y0), P(x1, y1), stroke: ax)
  draw.line(P(x0, y1), P(x1, y1), stroke: ax)

  // 刻度与标签
  for t in (0, 25, 50, 75) {
    let x = px(t)
    draw.line(P(x, y0), P(x, y0 + 12), stroke: tick)
    draw.content(P(x, y0 + 30), anchor: "north", text(fill: ink)[#t])
  }
  for w in (0, 5, 10, 15, 20) {
    let y = py(w)
    draw.line(P(x0, y), P(x0 - 12, y), stroke: tick)
    draw.content(P(x0 - 20, y), anchor: "east", text(fill: ink)[#w])
  }
  draw.content(P((x0 + x1) / 2, y0 + 72), anchor: "north", text(fill: ink)[时间 / h])
  draw.content(P(x0 - 82, (y0 + y1) / 2), anchor: "center",
    text(fill: ink)[#rotate(-90deg, reflow: true)[水质量分数 / %]])

  // 数据点（按原图逐点读取）
  let reds = (
    (0.5, 0.0), (5.2, 0.85), (15.0, 2.45), (26.2, 4.55),
    (50.0, 10.0), (62.5, 12.8), (75.0, 13.65),
  )
  let greys = (
    (5.5, 0.8), (12.4, 1.85), (14.5, 2.35), (16.8, 2.0), (18.6, 2.3),
    (20.8, 2.0), (23.2, 2.85), (40.4, 2.75), (43.2, 2.75), (46.0, 2.75),
    (50.2, 2.75), (65.0, 3.45), (72.5, 3.65),
  )
  let tris = (
    (5.0, 0.85), (12.0, 2.5), (14.0, 2.6), (16.0, 2.5), (18.0, 2.6),
    (20.0, 2.6), (22.5, 2.8), (32.0, 3.35), (40.0, 4.0), (43.0, 4.05),
    (46.0, 3.95), (50.0, 4.0), (52.5, 4.1), (66.5, 4.8), (68.0, 4.9),
    (70.0, 5.0), (72.0, 5.0), (74.5, 5.2),
  )
  for (t, w) in greys { circle(px(t), py(w), 9) }
  for (t, w) in tris { triangle(px(t), py(w), 10) }
  for (t, w) in reds { diamond(px(t), py(w), 12) }

  // 图例（左上角）
  let lx = 190
  let ly = 95
  diamond(lx, ly, 11)
  draw.content(P(lx + 28, ly), anchor: "west", text(fill: ink)[催化剂循环流（无膜）])
  circle(lx, ly + 34, 9)
  draw.content(P(lx + 28, ly + 34), anchor: "west", text(fill: ink)[催化剂循环流（本工作）])
  triangle(lx, ly + 68, 10)
  draw.content(P(lx + 28, ly + 68), anchor: "west", text(fill: ink)[渗透液（本工作）])

  // 标注与引线（位置按原图：无膜 ≈ y 11.5%，有膜 ≈ y 8.0%）
  draw.content(P(px(8.0), py(11.5)), anchor: "west", text(fill: ink)[无膜])
  draw.line(P(px(12.5), py(11.3)), P(px(47.5), py(9.4)), stroke: stroke(paint: ink, thickness: 0.8pt))
  draw.content(P(px(8.0), py(8.0)), anchor: "west", text(fill: ink)[有膜])
  draw.line(P(px(13.0), py(7.8)), P(px(62.5), py(3.9)), stroke: stroke(paint: ink, thickness: 0.8pt))
  draw.line(P(px(13.0), py(7.65)), P(px(70.0), py(3.95)), stroke: stroke(paint: ink, thickness: 0.8pt))
})
