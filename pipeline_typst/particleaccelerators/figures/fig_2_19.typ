// 图 2.19  相空间椭圆 (1)、(2) 与点 A、B（A'、B'）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8cm, height: 9.78cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 99
#let H = 121
#let u = 8 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#3b5fc0")
#let ell(cx, cy, rx, ry, rot, n: 60) = {
  let pts = ()
  let cr = calc.cos(rot) 
  let sr = calc.sin(rot)
  for k in range(n + 1) {
    let t = 2 * calc.pi * k / n
    let x0 = rx * calc.cos(t)
    let y0 = ry * calc.sin(t)
    pts.push(P(cx + x0 * cr - y0 * sr, cy + x0 * sr + y0 * cr))
  }
  pts
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上方椭圆（带缺口/端点 A、B）
  draw.line(..ell(48, 38, 36, 17, -0.3), stroke: (paint: blue, thickness: 0.8pt))
  draw.circle(P(12, 46), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(6, 66), anchor: "center", text(11pt, weight: "bold")[A])
  draw.circle(P(68, 28), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(74, 34), anchor: "center", text(11pt, weight: "bold")[B])
  // 轨迹方向小箭头
  draw.line(P(18, 44), P(14, 52), stroke: (paint: blue, thickness: 0.8pt),
    mark: (end: "stealth", fill: blue, scale: 0.5))
  // 下方椭圆（带标签 (1)'  (2)）
  draw.line(..ell(50, 86, 40, 14, 0.2), stroke: (paint: blue, thickness: 0.8pt))
  draw.circle(P(34, 78), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(28, 60), anchor: "center", text(9pt)[$A'$])
  draw.content(P(44, 58), anchor: "center", text(7pt)[(1)])
  draw.content(P(46, 86), anchor: "center", text(7pt)[(2)])
  draw.circle(P(52, 82), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(57, 66), anchor: "center", text(9pt)[B])
})
