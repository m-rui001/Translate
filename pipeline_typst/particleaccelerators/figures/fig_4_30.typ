// 图 4.30  X–Y 平面内的螺旋边界与参考粒子轨迹：AT、P(R, θ)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 12.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 213
#let H = 216
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let green = rgb("#2f9a5f")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标系 X 0..600, Y -300..300（像素框 20..200, 20..196）
  let X(v) = 20 + v / 600 * 180
  let Y(v) = 108 - v / 600 * 180
  draw.rect(P(20, 18), P(200, 198), stroke: 0.5pt, fill: none)
  for k in range(7) {
    let x = X(k * 100)
    draw.line(P(x, 198), P(x, 193), stroke: 0.4pt)
    draw.content(P(x, 206), anchor: "center", text(4.5pt)[#(k * 100)])
  }
  for k in range(-2, 4) {
    let y = Y(k * 100)
    draw.line(P(20, y), P(25, y), stroke: 0.4pt)
    draw.content(P(16, y), anchor: "east", text(4.5pt)[#(k * 100)])
  }
  draw.content(P(110, 214), anchor: "center", text(5.5pt)[$X$ [cm]])
  draw.content(P(8, 108), anchor: "center", text(5.5pt, rotate(-90deg)[$Y$ (cm]))
  draw.content(P(196, 14), anchor: "east", text(5pt)[$Z$])
  // 两条红色轨迹
  let r1 = ()
  let r2 = ()
  for k in range(61) {
    let t = k / 60
    r1.push(P(X(20 + t * 250), Y(40 + 260 * t + 40 * calc.sin(t * 3))))
    r2.push(P(X(230 + t * 100), Y(60 + 260 * t + 30 * calc.sin(t * 3 + 1))))
  }
  draw.line(..r1, stroke: (paint: red, thickness: 1.0pt))
  draw.line(..r2, stroke: (paint: red, thickness: 1.0pt))
  // 两条绿色轨迹（弯曲）
  let g1 = ()
  let g2 = ()
  for k in range(61) {
    let t = k / 60
    g1.push(P(X(180 + 260 * t), Y(40 + 120 * t * t - 60 * t)))
    g2.push(P(X(120 + 340 * t), Y(230 - 300 * t + 140 * t * t)))
  }
  draw.line(..g1, stroke: (paint: green, thickness: 1.0pt))
  draw.line(..g2, stroke: (paint: green, thickness: 1.0pt))
  // 中心点与径线
  draw.circle(P(X(300), Y(0)), radius: 1.2 * u, fill: black, stroke: none)
  draw.content(P(X(300), Y(-40)), anchor: "center", text(6pt)[$O$])
  draw.line(P(X(300), Y(0)), P(X(300), Y(120)), stroke: (paint: blue, thickness: 0.7pt))
  draw.content(P(X(330), Y(140)), anchor: "center", text(6pt, fill: blue)[$R$])
  draw.content(P(X(270), Y(30)), anchor: "center", text(6pt)[$theta$])
  // 螺旋边界文字
  draw.content(P(72, 120), anchor: "center", text(5.5pt)[螺旋边界])
  draw.circle(P(X(45), Y(140)), radius: 1.2 * u, fill: black, stroke: none)
  draw.content(P(X(20), Y(170)), anchor: "center", text(6pt)[在])
  // 点 P(R, θ)
  draw.circle(P(X(390), Y(90)), radius: 1.3 * u, fill: black, stroke: none)
  draw.content(P(X(430), Y(60)), anchor: "center", text(6.5pt)[P(R,θ)])
})
