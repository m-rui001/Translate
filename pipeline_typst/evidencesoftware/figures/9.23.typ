// =====================================================================
// 图 9.23 —— 测量百分比与随机选择概率
// 原图：figures/9.23.png（750×1167 px，图表位于下半部）
// 横轴：测量百分比（0–100）；纵轴：随机选择概率（0.0–0.5）。
// 蓝线、绿线为两条参考线；红色“+”为观测点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 650
#set page(width: W*1cm, height: 660 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#ff1010")
#let BL = rgb("#2020ff")
#let GR = rgb("#20e020")

#let pts = (
  (0, 0.070), (100, 0.065),
  (18, 0.015), (22, 0.015), (26, 0.030), (30, 0.060), (32, 0.030), (34, 0.010),
  (35, 0.020), (36, 0.050), (37, 0.080), (39, 0.010), (39, 0.050), (40, 0.040),
  (41, 0.120), (43, 0.030), (44, 0.060), (45, 0.100), (46, 0.110), (47, 0.030),
  (50, 0.020), (52, 0.080), (53, 0.120), (55, 0.070), (57, 0.140), (58, 0.020),
  (60, 0.040), (61, 0.130), (62, 0.020), (63, 0.090), (65, 0.020),
  (20, 0.100), (22, 0.100), (24, 0.100), (26, 0.130), (28, 0.100), (30, 0.120),
  (35, 0.140), (42, 0.140), (47, 0.110), (52, 0.100), (56, 0.200), (58, 0.200),
  (60, 0.200), (62, 0.250), (64, 0.300), (65, 0.280), (68, 0.330), (70, 0.330),
  (76, 0.500), (78, 0.500), (79, 0.400), (88, 0.400), (97, 0.290),
)

#context canvas({
  draw.rect(P(0, 0), P(650, 660), fill: white, stroke: none)
  let x0 = 92
  let x1 = 620
  let y0 = 30
  let y1 = 560
  let X(t) = x0 + t / 100 * (x1 - x0)
  let Y(v) = y1 - v / 0.5 * (y1 - y0)
  // 参考线
  draw.line(P(X(0), Y(0)), P(X(52), Y(0.5)), stroke: 1.6pt + BL)
  let prev = none
  for i in range(0, 61) {
    let t = 67 * i / 60
    let v = 0.5 * t / 67 + 0.0008 * calc.sin(i * 1.7)
    let pt = P(X(t), Y(v))
    if prev != none { draw.line(prev, pt, stroke: 1.9pt + GR) }
    prev = pt
  }
  // 观测点
  for (a, b) in pts {
    draw.line(P(X(a) - 5.5, Y(b)), P(X(a) + 5.5, Y(b)), stroke: 1.5pt + RD)
    draw.line(P(X(a), Y(b) - 5.5), P(X(a), Y(b) + 5.5), stroke: 1.5pt + RD)
  }
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt + K)
  for t in (0, 20, 40, 60, 80, 100) {
    draw.line(P(X(t), y1), P(X(t), y1 + 8), stroke: 1.1pt + K)
    draw.content(P(X(t), y1 + 30), text(size: 11pt)[#t], anchor: "center")
  }
  for (v, lab) in ((0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2"), (0.3, "0.3"), (0.4, "0.4"), (0.5, "0.5")) {
    draw.line(P(x0 - 8, Y(v)), P(x0, Y(v)), stroke: 1.1pt + K)
    draw.content(P(x0 - 14, Y(v)), text(size: 11pt)[#lab], anchor: "east")
  }
  draw.content(P((x0 + x1) / 2, 632), text(size: 12pt)[测量百分比], anchor: "center")
  draw.content(P(30, (y0 + y1) / 2), text(size: 12pt, rotate(-90deg, reflow: true)[随机选择概率]), anchor: "center")
})
