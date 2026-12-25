// =====================================================================
// 图 2.9  轨迹重建示例（左：第一条轨迹；右：第二条轨迹）
// 原图：fig_2_9.png（418×169 px）。两面板散点+折线：
// 红色十字=真实轨迹，蓝色圆点/线=重建轨迹；含图例和右下小插图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 418
#let H = 169
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh")
#let red = rgb("#d02020")
#let blue = rgb("#1f5fd0")

#let rnd(i, j) = calc.rem(calc.abs(i * 37 + j * 53 + i * j * 11), 23) / 23.0

#canvas({
  draw.rect(P(0, 0), P(418, 169), fill: white, stroke: none)
  // 左面板（x 8..196, y 8..145）
  let panel(x1, y1, x2, y2, up: true) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.7pt + black)
    // 真实轨迹（红叉）
    for i in range(0, 38) {
      let fx = 0.12 + 0.76 * rnd(i, 1)
      let base = if up { 0.12 + 0.70 * fx } else { 0.85 - 0.70 * fx }
      let fy = base + 0.12 * (rnd(i, 2) - 0.5)
      let cx = x1 + fx * (x2 - x1); let cy = y2 - fy * (y2 - y1)
      draw.line(P(cx - 2, cy - 2), P(cx + 2, cy + 2), stroke: 0.7pt + red)
      draw.line(P(cx - 2, cy + 2), P(cx + 2, cy - 2), stroke: 0.7pt + red)
    }
    // 重建轨迹（蓝色折线 + 圆点）
    let pts = ()
    for i in range(0, 20) {
      let t = i / 19
      let fx = 0.14 + 0.72 * t
      let base = if up { 0.14 + 0.68 * fx } else { 0.83 - 0.68 * fx }
      let fy = base + 0.035 * calc.sin(t * 9)
      let cx = x1 + fx * (x2 - x1); let cy = y2 - fy * (y2 - y1)
      pts.push(P(cx, cy))
      draw.circle(P(cx, cy), radius: 1.6 * u, fill: blue, stroke: none)
    }
    draw.line(..pts, stroke: 0.9pt + blue)
    // 图例
    draw.rect(P(x1 + 4, y1 + 2), P(x2 - 40, y1 + 24), fill: rgb("#ffffffee"), stroke: 0.4pt + luma(160))
    draw.line(P(x1 + 8, y1 + 10), P(x1 + 16, y1 + 10), stroke: 0.9pt + red)
    draw.content(P(x1 + 19, y1 + 10), text(size: 5pt)[真实路径], anchor: "west")
    draw.circle(P(x1 + 12, y1 + 19), radius: 1.6 * u, fill: blue, stroke: none)
    draw.content(P(x1 + 19, y1 + 19), text(size: 5pt)[重构结果], anchor: "west")
    // 右下插图（小矩形 + 点）
    draw.rect(P(x2 - 38, y2 - 30), P(x2 - 4, y2 - 4), fill: white, stroke: 0.5pt + black)
    for k in range(0, 4) {
      draw.line(P(x2 - 34 + k * 8, y2 - 8), P(x2 - 30 + k * 8, y2 - 24), stroke: 0.4pt + blue)
    }
  }
  panel(8, 8, 196, 145, up: true)
  panel(222, 8, 412, 145, up: false)
})
