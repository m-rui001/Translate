// 图 3.58  两面板：左：同心轨道/点阵；右：阶跃式上升散点（红/黄）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt)
#let W = 327
#let H = 136
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let gold = rgb("#d0a020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：多层同心轨道（密集）
  draw.rect(P(8, 10), P(150, 118), stroke: 0.45pt, fill: none)
  let cx = 79
  let cy = 64
  for k in range(1, 15) {
    let rr = k * 3.9
    let pts = ()
    for j in range(49) {
      let a = j / 48 * 2 * calc.pi
      let r2 = rr * (1 + 0.03 * calc.sin(a * 5 + k))
      pts.push(P(cx + r2 * calc.cos(a), cy + r2 * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: rgb("#111"), thickness: 0.45pt))
  }
  for k in range(4) {
    draw.content(P(14, 18 + k * 28), anchor: "west", text(3.6pt)[#(200 - k * 30)])
  }
  draw.content(P(79, 134), anchor: "center", text(4.5pt)[$X_("Lab")$ [m]])
  // 右：阶跃散点
  draw.rect(P(178, 10), P(318, 112), stroke: 0.45pt, fill: none)
  for k in range(6) {
    let x = 178 + k * 28
    draw.line(P(x, 112), P(x, 108), stroke: 0.35pt)
    draw.content(P(x, 120), anchor: "center", text(3.8pt)[#(k * 4)])
    let y = 112 - k * 20
    draw.line(P(178, y), P(182, y), stroke: 0.35pt)
    draw.content(P(174, y), anchor: "east", text(3.6pt)[#(20 + k * 10)])
  }
  // 前段下降（红），后段阶跃上升（红）
  for k in range(14) {
    let t = k / 13
    let x = 184 + t * 128
    let y = if t < 0.35 { 24 + (t / 0.35) * 46 } else if t < 0.48 { 70 } else { 70 - ((t - 0.48) / 0.52) * 42 }
    draw.circle(P(x, y), radius: 1.1 * u, fill: red, stroke: none)
  }
  // 黄色散点（右端高值）
  for k in range(4) {
    draw.circle(P(296 + k * 6, 30 - k * 4), radius: 1.1 * u, fill: gold, stroke: none)
  }
  draw.content(P(248, 132), anchor: "center", text(4.5pt)[$t$ [ms]])
})
