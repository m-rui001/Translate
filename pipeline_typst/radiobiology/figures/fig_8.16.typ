// =====================================================================
// 图 8.16 —— 照射剂量与出现淋巴细胞减少的时间、出现症状的患者比例
// 原图：fig_8.16.png（934×476 px）
// 纯 CeTZ 手绘：左轴 Time (hours) 0–5，右轴 % patients 0–100%，
// 蓝色实心点折线（时间随剂量下降）与紫色空心圆折线（患者百分比上升）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 476
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let X(d) = 92 + d / 10.5 * 714
#let YL(h) = 410 - h / 5 * 388
#let YR(p) = 410 - p / 100 * 388

#let blue = rgb("#1f4a9a")
#let purple = rgb("#8a3a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（细黑）
  draw.line(P(92, 410), P(92, 18), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(92, 410), P(844, 410), stroke: (paint: black, thickness: 1.4pt))
  // 左 y 刻度
  for h in range(0, 6) {
    draw.line(P(86, YL(h)), P(92, YL(h)), stroke: 1pt)
    T(74, YL(h), str(h), size: 8.45pt, anchor: "east")
  }
  draw.content(P(30, 214), text(size: 9.1pt, rotate(-90deg, reflow: true)[时间（小时）]), anchor: "center")
  // 右 y 刻度
  draw.line(P(860, 410), P(860, 18), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(860, 410), P(868, 410), stroke: 1pt)
  draw.line(P(860, 22), P(868, 22), stroke: 1pt)
  T(876, 410, [0%], size: 8.45pt, anchor: "west")
  T(876, 22, [100 %], size: 8.45pt, anchor: "west")
  draw.content(P(908, 214), text(size: 9.1pt, rotate(-90deg, reflow: true)[患者比例（%）]), anchor: "center")
  // x 刻度
  for d in range(0, 11) {
    draw.line(P(X(d), 410), P(X(d), 416), stroke: 1pt)
    T(X(d), 432, str(d), size: 8.45pt)
  }
  T(468, 462, [剂量（Gy）], size: 9.1pt)

  // 蓝色折线（时间，实心点）
  let bpts = ((2, 4.6), (3, 2.82), (4, 1.9), (5, 1.55), (6, 1.35), (7, 1.1), (8, 0.96), (9, 0.85), (10, 0.85))
  for i in range(bpts.len() - 1) {
    let (d1, v1) = bpts.at(i)
    let (d2, v2) = bpts.at(i + 1)
    draw.line(P(X(d1), YL(v1)), P(X(d2), YL(v2)), stroke: (paint: blue, thickness: 3pt))
  }
  for (d, v) in bpts {
    draw.circle(P(X(d), YL(v)), radius: 5 * u, fill: blue, stroke: none)
  }
  // 紫色折线（患者比例，空心圆）
  let ppts = ((2, 37), (3, 55), (4, 70), (5, 80), (6, 84), (7, 91), (8, 92), (9, 93), (10, 94))
  for i in range(ppts.len() - 1) {
    let (d1, v1) = ppts.at(i)
    let (d2, v2) = ppts.at(i + 1)
    draw.line(P(X(d1), YR(v1)), P(X(d2), YR(v2)), stroke: (paint: purple, thickness: 3pt))
  }
  for (d, v) in ppts {
    draw.circle(P(X(d), YR(v)), radius: 5 * u, fill: white, stroke: (paint: purple, thickness: 2.4pt))
  }
})
