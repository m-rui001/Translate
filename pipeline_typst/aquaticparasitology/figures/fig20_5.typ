// =====================================================================
// 图 20.5 —— 寄生虫感染、镉（Cd）与 PCB 处理下鱼类血浆平均皮质醇浓度
// 随时间的变化（Mean cortisol concentration, ng/mL）
// 原图：figures/fig20_5.png（1250 × 856 px）
//   · 横轴 Time [days]：0、20、40、60、80、100（采样日 0、28、46、64、89、104）；
//   · 纵轴 Mean cortisol concentration [ng/mL]：0–30，每 5 一标；
//   · 8 条处理曲线：Control（深蓝）、Inf & Cd & PCB（浅蓝）、Cd（珊瑚红）、
//     Inf & Cd（淡橙）、PCB（粉红）、Inf & PCB（黑）、Inf（青绿）、
//     Cd & PCB（黄绿）；方形点标记，右上角三处 * 表示与对照差异显著。
// 数据点按原图像素位置量取并换算为数值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 856
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(32), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(32), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 数据坐标 → 像素坐标
#let X(d) = 119 + d * 10.0
#let Y(v) = 642 - v * 20.47
// 折线 + 方形标记
#let series(vals, col, th: 4, ms: 7) = {
  let pts = ((X(0), Y(vals.at(0))), (X(28), Y(vals.at(1))), (X(46), Y(vals.at(2))),
             (X(64), Y(vals.at(3))), (X(89), Y(vals.at(4))), (X(104), Y(vals.at(5))))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: S(th)))
  for p in pts {
    draw.rect(P(p.at(0) - ms, p.at(1) - ms), P(p.at(0) + ms, p.at(1) + ms), fill: col, stroke: (paint: col, thickness: S(1.5)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 坐标轴 =====================
  draw.line(P(108, 12), P(108, 646), stroke: (paint: black, thickness: S(5)))
  draw.line(P(108, 644), P(1245, 644), stroke: (paint: black, thickness: S(5)))
  for v in range(0, 31, step: 5) {
    let y = Y(v)
    draw.line(P(108, y), P(90, y), stroke: (paint: black, thickness: S(4)))
    T(78, y, str(v), size: S(34), anchor: "east", weight: "bold")
  }
  for d in range(0, 101, step: 20) {
    let x = X(d)
    draw.line(P(x, 644), P(x, 668), stroke: (paint: black, thickness: S(4)))
    T(x, 690, str(d), size: S(34), weight: "bold")
  }
  T(650, 746, [时间 [天]], size: S(36), weight: "bold")
  T(20, 420, [平均皮质醇浓度 [ng/mL]], size: S(32), ang: -90deg, weight: "bold")

  // ===================== 8 条处理曲线 =====================
  let c_blue = rgb("#2f4a78")
  let c_pale = rgb("#cfe4e8")
  let c_red = rgb("#d9605a")
  let c_orange = rgb("#f2d08a")
  let c_pink = rgb("#d86a9a")
  let c_black = rgb("#1a1a1a")
  let c_teal = rgb("#5ab8b8")
  let c_green = rgb("#8fc22a")
  series((4.6, 4.4, 12.0, 13.7, 7.8, 10.3), c_blue)
  series((3.7, 4.2, 4.5, 9.3, 11.2, 17.3), c_pale, th: 4.5)
  series((2.7, 6.8, 12.7, 16.7, 17.8, 3.8), c_red)
  series((2.5, 3.0, 6.0, 15.9, 11.0, 3.3), c_orange)
  series((2.9, 6.0, 8.9, 13.1, 5.6, 8.5), c_pink)
  series((2.8, 4.6, 6.9, 17.6, 10.2, 10.0), c_black, th: 5)
  series((4.0, 5.2, 8.4, 8.5, 11.7, 29.2), c_teal)
  series((2.6, 4.1, 6.3, 6.4, 3.9, 5.5), c_green)

  // ===================== 显著性星号 =====================
  T(X(104) + 6, Y(29.2) - 14, "*", size: S(56), weight: "bold")
  T(X(89), Y(17.8) - 26, "*", size: S(56), weight: "bold")
  T(X(104), Y(17.3) - 26, "*", size: S(56), weight: "bold")

  // ===================== 图例 =====================
  let items = (
    ("对照", c_blue), ("感染 & Cd & PCB", c_pale), ("Cd", c_red), ("感染 & Cd", c_orange),
    ("PCB", c_pink), ("感染 & PCB", c_black), ("感染", c_teal), ("Cd & PCB", c_green),
  )
  let ly0 = 78
  for i in range(0, items.len()) {
    let y = ly0 + i * 49
    let col = items.at(i).at(1)
    draw.line(P(206, y), P(240, y), stroke: (paint: col, thickness: S(4)))
    draw.rect(P(215, y - 8), P(231, y + 8), fill: col, stroke: none)
    T(262, y, items.at(i).at(0), size: S(32), anchor: "west", weight: "bold")
  }
})
