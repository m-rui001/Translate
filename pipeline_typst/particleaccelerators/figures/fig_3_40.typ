// 图 3.40  多种 Gγ 与能量下三粒子的自旋分量、投影相图与球面轨迹（3×3 面板）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 12.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 1358
#let H = 1256
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#3b5fc0")
#let red = rgb("#c0392b")
#let purple = rgb("#7a3fa8")
#let gold = rgb("#c09a20")
#let teal = rgb("#2f9a9a")
// 面板标题（3 列 × 3 行）
#let titles = ([$E = 200$ keV], [$G gamma = 2$], [$G gamma = 2.5$])
// 顶部标题
#let top(ox, t) = draw.content(P(ox + 150, 20), anchor: "center", text(8pt)[#t])
// 波形面板
#let wave(ox, oy, amp, kind) = {
  draw.rect(P(ox, oy), P(ox + 300, oy + 120), stroke: (paint: rgb("#333"), thickness: 0.4pt), fill: none)
  for j in range(if kind == 0 { 2 } else { 1 }) {
    let pts = ()
    for k in range(101) {
      let t = k / 100
      let x = ox + 8 + t * 284
      let y = oy + 60 + amp * calc.sin(t * (if kind == 0 { 26 } else { 8 }) * calc.pi) * (if j == 0 { 1 } else { 0.5 })
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: (blue, red, purple).at(kind), thickness: 0.4pt))
  }
  draw.line(P(ox + 8, oy + 60), P(ox + 292, oy + 60), stroke: (paint: red, thickness: 0.3pt, dash: "dashed"))
}
// 相图面板（圆形/同心环）
#let phase(ox, oy, n) = {
  draw.rect(P(ox, oy), P(ox + 300, oy + 280), stroke: (paint: rgb("#333"), thickness: 0.4pt), fill: none)
  let cx = ox + 150
  let cy = oy + 140
  for j in range(n) {
    let r = 40 + j * (if n > 5 { 8 } else { 40 })
    let pts = ()
    for k in range(49) {
      let a = k / 48 * 2 * calc.pi
      let rr = r * (1 + 0.05 * calc.sin(a * 3 + j))
      pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: blue, thickness: 0.4pt))
  }
  draw.content(P(ox + 40, oy + 30), anchor: "center", text(4.5pt)[粒子 1])
  draw.content(P(ox + 6, cy), anchor: "east", text(4pt)[$S_y$])
  draw.content(P(cx, oy + 276), anchor: "center", text(4pt)[$S_z$])
}
// 球面轨迹面板
#let sphere(ox, oy, style) = {
  draw.rect(P(ox, oy), P(ox + 300, oy + 250), stroke: (paint: rgb("#333"), thickness: 0.4pt), fill: none)
  let cx = ox + 150
  let cy = oy + 130
  // 球轮廓与经纬线
  let pts = ()
  for k in range(49) {
    let a = k / 48 * 2 * calc.pi
    pts.push(P(cx + 90 * calc.cos(a), cy + 90 * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: teal, thickness: 0.35pt))
  for k in range(4) {
    let r = 90 * calc.sin((k + 1) * 0.36)
    let yy = cy - 90 * calc.cos((k + 1) * 0.36)
    draw.line(P(cx - r, yy), P(cx + r, yy), stroke: (paint: teal, thickness: 0.25pt))
  }
  // 彩色轨迹
  if style == 0 {
    for k in range(5) {
      draw.line(P(cx - 30 + k * 4, cy - 40), P(cx + 30 - k * 4, cy - 40), stroke: (paint: gold, thickness: 0.7pt))
    }
  } else if style == 1 {
    for k in range(5) {
      let r = 70 - k * 10
      draw.line(P(cx - r, cy - 30), P(cx + r, cy - 30), stroke: (paint: gold, thickness: 0.6pt))
      draw.line(P(cx - r, cy + 30), P(cx + r, cy + 30), stroke: (paint: purple, thickness: 0.6pt))
    }
  } else {
    draw.line(P(cx - 26, cy - 40), P(cx + 26, cy - 40), stroke: (paint: gold, thickness: 0.7pt))
  }
  draw.content(P(ox + 40, oy + 26), anchor: "center", text(4.5pt)[粒子 1])
  draw.content(P(cx, oy + 240), anchor: "center", text(4pt)[$X$])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 第一行：三幅波形
  for j in range(3) { top(j * 450 + 20, titles.at(j)) }
  wave(10, 40, 24, 0)
  wave(460, 40, 44, 1)
  wave(910, 40, 22, 2)
  // 第二行：三幅相图
  phase(10, 200, 9)
  phase(460, 200, 3)
  phase(910, 200, 2)
  // 第三行：三幅球面轨迹
  sphere(10, 520, 0)
  sphere(460, 520, 1)
  sphere(910, 520, 2)
  // 第二/三行右侧额外说明线
  draw.content(P(1358 - 10, 10), anchor: "east", text(4pt)[zguplot ...])
})
