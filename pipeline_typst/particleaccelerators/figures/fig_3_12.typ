// 图 3.12  相对论回旋加速器的磁场、同步频率与粒子轨道（三面板组合）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt)
#let W = 326
#let H = 133
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：半球/轨道示意 =====
  draw.line(P(14, 70), P(58, 40), P(96, 44), P(104, 78), P(88, 108), P(48, 112), P(16, 94), P(14, 70),
    stroke: (paint: rgb("#555"), thickness: 0.5pt))
  draw.line(P(14, 70), P(68, 30), stroke: (paint: red, thickness: 0.6pt))
  draw.line(P(58, 40), P(68, 30), stroke: 0.5pt)
  draw.line(P(68, 30), P(110, 74), P(96, 112), stroke: (paint: red, thickness: 0.5pt))
  draw.content(P(86, 94), anchor: "center", text(4.5pt, fill: red)[$R$])
  draw.content(P(40, 54), anchor: "center", text(4.5pt)[$R_0$])
  // ===== 中：B(r) 随半径变化 =====
  draw.rect(P(116, 18), P(212, 108), stroke: 0.5pt, fill: none)
  draw.line(P(120, 26), P(186, 26), P(202, 44), P(208, 80), stroke: (paint: rgb("#222"), thickness: 0.8pt))
  draw.content(P(160, 12), anchor: "center", text(5pt)[$B$ [T]])
  for k in range(4) {
    draw.line(P(116, 28 + k * 24), P(120, 28 + k * 24), stroke: 0.4pt)
    draw.line(P(145 + k * 20, 108), P(145 + k * 20, 104), stroke: 0.4pt)
  }
  draw.content(P(164, 124), anchor: "center", text(5pt)[$R$ [m]])
  draw.content(P(152, 60), anchor: "center", text(4.2pt)[$omega_c < omega_0$])
  draw.content(P(152, 74), anchor: "center", text(4.2pt)[$B(r) < 0$])
  // ===== 右：同步频率/相对论质量因子 =====
  draw.rect(P(224, 18), P(320, 108), stroke: 0.5pt, fill: none)
  let pts = ()
  for k in range(31) {
    let t = k / 30
    let x = 230 + t * 86
    let y = 96 - 66 * (1 - calc.exp(-t * 2.6)) + 14 * t
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: red, thickness: 0.7pt))
  for k in range(8) {
    draw.circle(P(236 + k * 10, 92 - 66 * (1 - calc.exp(-(k * 10 / 86) * 2.6)) + 14 * (k * 10 / 86)), radius: 0.6 * u, fill: red, stroke: none)
  }
  draw.content(P(274, 12), anchor: "center", text(5pt)[$f$ vs $E$])
  draw.content(P(274, 66), anchor: "center", text(4.2pt)[$gamma = 1$])
  draw.content(P(274, 78), anchor: "center", text(4.2pt)[静磁场])
  for k in range(4) {
    draw.content(P(230, 36 + k * 20), anchor: "east", text(4pt)[#(k)])
  }
  draw.content(P(274, 122), anchor: "center", text(4.5pt)[$B rho$ [T m]])
})
