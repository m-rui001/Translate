// 图 3.32  自旋积分与进动：ΣSX、ΣSY、|ΣS| 随 Gγ 的变化（三条曲线 + 尖峰）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt)
#let W = 326
#let H = 135
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#2f8f5f")
#let blue = rgb("#2f5fc0")
#let purple = rgb("#7a3fa8")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(46, 18), P(250, 108), stroke: 0.5pt, fill: none)
  // 横轴 1.790..1.803
  for k in range(7) {
    let x = 46 + k * 34
    draw.line(P(x, 108), P(x, 103), stroke: 0.4pt)
    draw.content(P(x, 116), anchor: "center", text(4.2pt)[#(1.79 + k * 0.0022)])
  }
  // 左轴 1.792..1.803（自旋积分）
  for k in range(7) {
    let y = 108 - k * 15
    draw.line(P(46, y), P(51, y), stroke: 0.4pt)
    draw.content(P(42, y), anchor: "east", text(4pt)[#(1.792 + k * 0.0018)])
  }
  // 右轴 0..1 (|ΣS|)
  for k in range(6) {
    let y = 108 - k * 18
    draw.line(P(250, y), P(245, y), stroke: 0.4pt)
    draw.content(P(254, y), anchor: "west", text(4pt)[#(k * 0.2)])
  }
  draw.content(P(148, 130), anchor: "center", text(5pt)[$G gamma$])
  draw.content(P(22, 62), anchor: "center", text(4.7pt, rotate(-90deg)[自旋积分]))
  // 绿色曲线（缓慢衰减）
  let g = ()
  for k in range(41) {
    let t = k / 40
    let x = 46 + t * 200
    let y = 30 + 34 * calc.exp(-t * 1.6) + 4 * calc.sin(t * 9)
    g.push(P(x, y))
  }
  draw.line(..g, stroke: (paint: green, thickness: 0.7pt))
  // 紫色直线（上升）
  draw.line(P(46, 104), P(244, 22), stroke: (paint: purple, thickness: 0.7pt))
  // 蓝色抖动曲线
  let b = ()
  for k in range(81) {
    let t = k / 80
    let x = 46 + t * 200
    let y = 78 + 10 * calc.sin(t * 50) * (0.4 + 0.6 * t) + 18 * t * t
    b.push(P(x, y))
  }
  draw.line(..b, stroke: (paint: blue, thickness: 0.5pt))
  // 图例
  draw.line(P(90, 8), P(100, 8), stroke: (paint: purple, thickness: 0.6pt))
  draw.content(P(104, 8), anchor: "west", text(4pt)[$S_X$])
  draw.line(P(126, 8), P(136, 8), stroke: (paint: green, thickness: 0.6pt))
  draw.content(P(140, 8), anchor: "west", text(4pt)[$S_Z$])
  draw.line(P(162, 8), P(172, 8), stroke: (paint: blue, thickness: 0.6pt))
  draw.content(P(176, 8), anchor: "west", text(4pt)[$|S|$])
})
