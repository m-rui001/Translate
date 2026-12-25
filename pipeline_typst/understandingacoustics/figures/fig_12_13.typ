// 图 12.13 无限大刚性壁前的点源与壁后镜像：左侧实线波场、右侧虚线（透射/镜像）波场
#set page(width: 12.2cm, height: 8.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 393
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let green = rgb("#4aa06a")
#let orange = rgb("#e08a4a")
#let red = rgb("#c02a2a")

// 以给定圆心、半径在指定 x 区间内画圆弧
#let arcclip(cx, cy, r, xmin, xmax, col, dash: "solid", s: 1.1pt) = {
  let seg = ()
  for i in range(241) {
    let a = (-80 + 160 * i / 240) * 1deg
    let x = cx + r * calc.cos(a)
    let y = cy + r * calc.sin(a)
    if x >= xmin and x <= xmax and y >= 0 and y <= H {
      seg.push(P(x, y))
    } else {
      if seg.len() > 1 { draw.line(..seg, stroke: s + col, dash: dash) }
      seg = ()
    }
  }
  if seg.len() > 1 { draw.line(..seg, stroke: s + col, dash: dash) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 刚性壁 x=358 与右侧斜线阴影
  draw.line(P(358, 5), P(358, 388), stroke: 2.4pt + ink)
  for k in range(17) {
    let y = 14 + k * 23
    draw.line(P(358, y), P(382, y + 13), stroke: 1pt + ink)
  }
  let sx = 125
  let sy = 172
  let ix = 450
  let iy = 172
  // 左侧：绿色同心圆（黑源）与橙色圆弧（镜像红源）
  for k in range(6) {
    draw.circle(P(sx, sy), radius: (25 + k * 28) * u, fill: none, stroke: 1pt + green)
  }
  for k in range(5) {
    arcclip(ix, iy, 300 + k * 34, 0, 354, orange, s: 1pt)
  }
  // 右侧：虚线同心圆与虚线橙色弧
  for k in range(6) {
    draw.circle(P(ix, iy), radius: (20 + k * 26) * u, fill: none, stroke: 1pt + green, dash: "dashed")
  }
  for k in range(6) {
    arcclip(sx, sy, 238 + k * 34, 364, 542, orange, dash: "dashed", s: 0.9pt)
  }
  // 源点
  draw.circle(P(sx, sy), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(ix, iy), radius: 8 * u, fill: red, stroke: none)
})
