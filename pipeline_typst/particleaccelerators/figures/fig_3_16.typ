// 图 3.16  极坐标网格（同心圆与径向线）中的点 m(R, θ)、ΔR、Δθ、X、Y
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 171
#let H = 121
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 52
  let cy = 74
  // 同心圆
  for k in range(1, 8) {
    let r = k * 8.2
    // 用多段线近似整圆
    let pts = ()
    for j in range(49) {
      let a = j / 48 * 2 * calc.pi
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.45pt))
  }
  // 径向线（角度 0、30、60、90...）
  for k in range(13) {
    let a = k * 15 * calc.pi / 180
    draw.line(P(cx, cy), P(cx + 58 * calc.cos(a), cy - 58 * calc.sin(a)), stroke: (paint: black, thickness: 0.45pt))
  }
  draw.circle(P(cx, cy), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(cx - 8, cy + 8), anchor: "center", text(8pt)[$O$])
  // X、Y 轴
  draw.line(P(cx, cy), P(166, cy), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(160, cy - 8), anchor: "center", text(8pt)[$X$])
  draw.line(P(cx, cy), P(cx, 12), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(cx - 8, 10), anchor: "center", text(8pt)[$Y$])
  // 点 m(R, θ)
  let mx = cx + 42 * calc.cos(35 * calc.pi / 180)
  let my = cy - 42 * calc.sin(35 * calc.pi / 180)
  draw.circle(P(mx, my), radius: 1.2 * u, fill: black, stroke: none)
  draw.line(P(cx, cy), P(mx, my), stroke: (paint: red, thickness: 0.8pt))
  draw.content(P(cx + 16, cy - 26), anchor: "center", text(8pt, fill: red)[$R$])
  draw.content(P(mx + 12, my + 8), anchor: "center", text(7pt)[$m(R, theta)$])
  // 蓝色 Δθ 弧与红色 ΔR 标注
  draw.line(P(mx, my), P(mx + 16, my - 6), stroke: (paint: blue, thickness: 0.7pt))
  draw.content(P(mx + 10, my - 16), anchor: "center", text(6pt, fill: blue)[$Delta theta$])
  draw.line(P(mx, my), P(mx + 8, my + 10), stroke: (paint: red, thickness: 0.7pt))
  draw.content(P(mx + 22, my + 10), anchor: "center", text(6pt, fill: red)[$Delta R$])
  draw.content(P(cx + 30, cy - 44), anchor: "center", text(6pt, fill: blue)[$theta$])
})
