// 图 3.11  磁极间的磁场分布与不同半径的闭合轨道、同步频率曲线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 3.94cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 326
#let H = 107
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：磁极与轨道 =====
  draw.content(P(64, 8), anchor: "center", text(6pt)[磁极])
  for k in range(5) {
    draw.line(P(16, 24 + k * 8), P(104, 24 + k * 8), stroke: (paint: rgb("#2f5fc0"), thickness: 1.2pt))
    draw.line(P(16, 70 + k * 8), P(104, 70 + k * 8), stroke: (paint: rgb("#c0392b"), thickness: 1.2pt))
  }
  draw.content(P(64, 100), anchor: "center", text(6pt)[磁极])
  draw.line(P(6, 55), P(124, 55), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(118, 46), anchor: "center", text(5.5pt)[$R$])
  draw.content(P(24, 50), anchor: "center", text(5pt)[$R_0$])
  draw.line(P(40, 44), P(54, 20), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(40, 66), P(54, 90), stroke: (paint: black, thickness: 0.7pt))
  // ===== 中：圆形轨道与极面 =====
  draw.circle(P(148, 52), radius: 38 * u, stroke: (paint: black, thickness: 0.5pt))
  draw.circle(P(148, 52), radius: 30 * u, stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(148, 52), P(172, 22), stroke: 0.5pt)
  draw.content(P(168, 36), anchor: "center", text(5pt)[$R_0$])
  draw.content(P(168, 62), anchor: "center", text(5pt)[$R$])
  // ===== 右：B 场与同步频率 =====
  draw.rect(P(206, 14), P(266, 80), stroke: 0.5pt, fill: none)
  draw.line(P(206, 28), P(250, 28), P(262, 46), stroke: (paint: black, thickness: 0.7pt))
  draw.content(P(206, 10), anchor: "west", text(5pt)[$B$ [T]])
  draw.content(P(234, 88), anchor: "center", text(5pt)[$B$ [T]])
  draw.content(P(222, 50), anchor: "center", text(4.5pt)[$omega_0 = q B / m$])
  draw.content(P(222, 62), anchor: "center", text(4.5pt)[等时])
  // 右侧小图：频率随 B 的变化
  draw.rect(P(276, 14), P(324, 90), stroke: 0.5pt, fill: none)
  draw.line(P(280, 30), P(320, 30), stroke: 0.5pt)
  let pts = ()
  for k in range(21) {
    let t = k / 20
    let x = 280 + t * 38
    let y = 76 - 50 * t * t
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#c0392b"), thickness: 0.6pt))
  draw.content(P(300, 8), anchor: "center", text(4.5pt)[$omega_0$ / 同步])
})
