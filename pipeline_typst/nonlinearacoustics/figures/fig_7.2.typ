// =====================================================================
// 图 7.2 —— 三种不同条件下速度随距离的测量点分布 (a)(b)(c)
// 原图：figures/fig_7.2.png（508×394 px）
//   纵轴 Velocity - cm/s（0–12），横轴 Distance - cm（0–18）
//   (a) 实心圆：距离约 10 cm 后速度急剧跃升到 ~10.5 cm/s
//   (b) 空心圆：速度缓慢上升至 ~3.7 cm/s
//   (c) 实心三角：低速平台 ~1.8–2.0 cm/s
// 坐标沿用原图像素（左上原点，y 向下）；散点按原图读数摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 508
#let H = 394
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

// 坐标映射：x∈[0,18] → px 70..470；y∈[0,12] → px 330..45
#let X(x) = 70 + (470 - 70) * x / 18
#let Y(v) = 330 - (330 - 45) * v / 12

// 三组数据点（x, y）
#let A = ((3.8, 0.35), (5.0, 0.45), (6.0, 0.85), (7.0, 1.25), (7.9, 2.0), (8.9, 4.0), (9.1, 6.0), (10.3, 9.7), (11.2, 10.7), (12.2, 10.65), (13.2, 10.55), (14.2, 10.45), (15.2, 10.3), (16.7, 10.0))
#let B = ((3.9, 0.35), (5.9, 0.55), (7.0, 1.0), (7.9, 1.35), (9.1, 2.0), (10.3, 2.35), (11.3, 3.0), (12.3, 3.5), (13.2, 3.75), (14.2, 3.75), (15.2, 3.75), (16.7, 3.65))
#let C = ((3.8, 0.35), (5.8, 0.5), (6.9, 0.72), (7.9, 1.0), (9.0, 1.45), (10.3, 1.75), (11.3, 1.85), (12.2, 1.95), (13.2, 2.0), (14.2, 1.9), (15.2, 1.85), (16.7, 1.8))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(70, 330), P(70, 22), stroke: 1.5pt)
  draw.line(P(70, 330), P(478, 330), stroke: 1.5pt)
  // 横轴刻度 0, 5, 10, 15
  for (lab, x) in (("0", 0), ("5", 5), ("10", 10), ("15", 15)) {
    draw.line(P(X(x), 330), P(X(x), 340), stroke: 1.2pt)
    draw.content(P(X(x), 358), text(size: 11pt)[#lab], anchor: "center")
  }
  // 纵轴刻度 0, 5, 10
  for (lab, v) in (("0", 0), ("5", 5), ("10", 10)) {
    draw.line(P(70, Y(v)), P(60, Y(v)), stroke: 1.2pt)
    draw.content(P(50, Y(v)), text(size: 11pt)[#lab], anchor: "east")
  }
  draw.content(P(270, 384), text(size: 11.5pt, weight: "bold")[距离 – cm], anchor: "center")
  draw.content(P(22, 175), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[速度 – cm/s]), anchor: "center")

  // 组 (a)：实心圆
  for (x, v) in A {
    draw.circle(P(X(x), Y(v)), radius: 3.8 * u, fill: black, stroke: none)
  }
  // 组 (b)：空心圆
  for (x, v) in B {
    draw.circle(P(X(x), Y(v)), radius: 3.8 * u, fill: white, stroke: 1.3pt)
  }
  // 组 (c)：实心三角
  for (x, v) in C {
    let cx = X(x)
    let cy = Y(v)
    draw.line(P(cx, cy - 5.5), P(cx - 5, cy + 4.5), P(cx + 5, cy + 4.5), close: true, fill: black, stroke: none)
  }

  // 右侧组标签
  draw.content(P(483, Y(10.0)), text(size: 11pt, weight: "bold")[(a)], anchor: "west")
  draw.content(P(483, Y(3.7)), text(size: 11pt, weight: "bold")[(b)], anchor: "west")
  draw.content(P(483, Y(1.8)), text(size: 11pt, weight: "bold")[(c)], anchor: "west")
})
