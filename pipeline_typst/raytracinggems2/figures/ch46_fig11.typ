// ============================================================
// 图 46-11：两个虚线网格中的法向与反射采样（849×284 像素）
// 左：法向 N 与倾斜表面、黑色虚线圆；右：采样方向与红色虚线圆。
// ============================================================
#set page(width: 849pt, height: 284pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(120, 190, 40)
#let dash-gray = (paint: rgb(150, 150, 150), thickness: 1pt, dash: (4pt, 3pt))

#let grid(x0, y0, cols, rows, cw, ch) = {
  for c in range(cols + 1) {
    draw.line(P(x0 + c * cw, y0), P(x0 + c * cw, y0 + rows * ch), stroke: dash-gray)
  }
  for r in range(rows + 1) {
    draw.line(P(x0, y0 + r * ch), P(x0 + cols * cw, y0 + r * ch), stroke: dash-gray)
  }
}
#let rrect(cx, cy, w, h, ang, fill) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1.2pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 284), fill: white, stroke: none)
  // 两个虚线网格
  grid(18, 20, 8, 5, 50, 32)
  grid(452, 20, 8, 5, 50, 32)
  // 灰色地面条
  draw.rect(P(18, 192), P(418, 212), fill: rgb(150, 150, 150), stroke: none)
  draw.rect(P(452, 192), P(828, 212), fill: rgb(150, 150, 150), stroke: none)

  // 左图
  draw.line(P(232, 212), P(232, 148), stroke: (paint: black, thickness: 1.2pt, dash: (5pt, 4pt)), mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(220, 155), anchor: "east", text(size: 15pt, weight: "bold")[N])
  draw.circle(P(232, 212), radius: 5, fill: white, stroke: 1.1pt + black)
  draw.line(P(232, 212), P(290, 138), stroke: 1.3pt + black)
  draw.circle(P(290, 138), radius: 3.5, fill: black, stroke: none)
  rrect(278, 172, 34, 46, -0.5, rgb(90, 90, 90))
  draw.circle(P(252, 200), radius: 28, fill: none, stroke: (paint: black, thickness: 1.2pt, dash: (5pt, 4pt)))
  // 绿色夹角弧
  let arc = ()
  for i in range(9) {
    let a = (235 + 30 * i / 8) * calc.pi / 180
    arc.push(P(232 + 42 * calc.cos(a), 212 + 42 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.4pt + green)

  // 右图
  draw.line(P(682, 212), P(682, 150), stroke: (paint: black, thickness: 1.2pt, dash: (5pt, 4pt)), mark: (end: "stealth", scale: 0.55, fill: black))
  draw.content(P(670, 155), anchor: "east", text(size: 15pt, weight: "bold")[N])
  draw.circle(P(682, 212), radius: 5, fill: white, stroke: 1.1pt + black)
  draw.line(P(682, 212), P(760, 126), stroke: 1.3pt + black)
  draw.circle(P(760, 126), radius: 3.5, fill: black, stroke: none)
  draw.circle(P(760, 126), radius: 13, fill: none, stroke: (paint: rgb(200, 30, 40), thickness: 1.4pt, dash: (4pt, 3pt)))
  rrect(806, 58, 36, 34, -0.35, rgb(90, 90, 90))
  draw.circle(P(688, 216), radius: 26, fill: none, stroke: (paint: black, thickness: 1.2pt, dash: (5pt, 4pt)))

  // 底部绿色分隔线
  draw.line(P(16, 265), P(832, 265), stroke: 5pt + rgb(0, 71, 49))
})
