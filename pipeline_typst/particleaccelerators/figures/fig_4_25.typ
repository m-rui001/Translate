// 图 4.25  双面板：σ_z 与 σ_θ 及 Qz 随 KOBJ 的变化（V 形紫线、红上升线、蓝散点）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 256
#let H = 173
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#6a2f9c")
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#let orange = rgb("#d07020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左框 σ_z
  draw.rect(P(24, 18), P(150, 128), stroke: 0.4pt, fill: none)
  // 右框 σ_θ + Qz
  draw.rect(P(164, 18), P(244, 128), stroke: 0.4pt, fill: none)
  // 顶部横轴 KOBJ E [MeV] 50..300
  for k in range(6) {
    let x = 24 + k * 25.2
    draw.line(P(x, 18), P(x, 22), stroke: 0.35pt)
    draw.content(P(x, 8), anchor: "center", text(3.6pt)[#(50 + k * 50)])
  }
  // 左轴 σ_z 0.25..0.65
  for k in range(5) {
    let y = 128 - k * 27.5
    draw.line(P(24, y), P(29, y), stroke: 0.35pt)
    draw.content(P(20, y), anchor: "east", text(3.6pt)[#(0.25 + k * 0.1)])
  }
  // 右轴 0..1 与 -0.6..0.6
  for k in range(5) {
    draw.content(P(154, 128 - k * 27.5), anchor: "west", text(3.4pt)[#(k * 0.2)])
    draw.content(P(248, 128 - k * 27.5), anchor: "west", text(3.4pt)[#(-0.6 + k * 0.3)])
  }
  draw.content(P(88, 146), anchor: "center", text(4.5pt)[KOBJ $E$ [MeV]])
  draw.content(P(8, 72), anchor: "center", text(4.2pt, rotate(-90deg)[$sigma_z$ [m]]))
  draw.content(P(256, 72), anchor: "center", text(4.2pt, rotate(-90deg)[$sigma_theta$ [rad]]))
  // 左图：V 形紫色曲线
  let vp = ()
  for k in range(21) {
    let t = k / 20
    let x = 28 + t * 118
    let y = 122 - 92 * (2 * t - 1) * (2 * t - 1)
    vp.push(P(x, y))
  }
  draw.line(..vp, stroke: (paint: purple, thickness: 1.0pt))
  for k in range(8) {
    let t = k / 7
    draw.circle(P(28 + t * 118, 122 - 92 * (2 * t - 1) * (2 * t - 1)), radius: 0.7 * u, fill: red, stroke: none)
  }
  // 左图：蓝点下降、橙色点下降
  for k in range(8) {
    let t = k / 7
    draw.circle(P(28 + t * 118, 34 + t * 40), radius: 0.7 * u, fill: blue, stroke: none)
    draw.circle(P(28 + t * 118, 40 + t * 46), radius: 0.7 * u, fill: orange, stroke: none)
  }
  // 右图：红色上升点
  for k in range(8) {
    let t = k / 7
    draw.circle(P(168 + t * 72, 124 - t * 96), radius: 0.7 * u, fill: red, stroke: none)
  }
  // 右图：蓝色水平点
  for k in range(6) {
    let t = k / 5
    draw.circle(P(168 + t * 72, 30 + t * 12), radius: 0.7 * u, fill: blue, stroke: none)
  }
  draw.line(P(168, 30), P(240, 42), stroke: (paint: blue, thickness: 0.4pt))
  draw.content(P(200, 50), anchor: "center", text(3.6pt)[$Q_z$])
})
