// ============================================================
// 图 46-6：虚线网格中的反射采样对比（849×322 像素）
// 左：反射方向 R 落在倾斜深色薄片附近；右：R 落在红色虚线圆内。
// V 为视线方向，网格为像素/空间分块。
// ============================================================
#set page(width: 849pt, height: 322pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(120, 190, 40)
#let dg = (paint: rgb(150, 150, 150), thickness: 1pt, dash: (4pt, 3pt))

#let grid(x0, y0, cols, rows, cw, ch) = {
  for c in range(cols + 1) {
    draw.line(P(x0 + c * cw, y0), P(x0 + c * cw, y0 + rows * ch), stroke: dg)
  }
  for r in range(rows + 1) {
    draw.line(P(x0, y0 + r * ch), P(x0 + cols * cw, y0 + r * ch), stroke: dg)
  }
}
#let rrect(cx, cy, w, h, ang, fill) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1.2pt + black)
}
#let eye(cx, cy) = {
  draw.line(..(P(cx - 18, cy), P(cx + 14, cy - 9), P(cx - 2, cy + 14)), close: true, fill: white, stroke: 1.4pt + black)
  draw.line(P(cx - 2, cy + 2), P(cx + 10, cy + 12), stroke: 1.4pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 322), fill: white, stroke: none)
  grid(18, 20, 8, 5, 49, 29)
  grid(460, 20, 8, 5, 49, 29)
  draw.rect(P(18, 165), P(410, 182), fill: rgb(150, 150, 150), stroke: none)
  draw.rect(P(460, 165), P(828, 182), fill: rgb(150, 150, 150), stroke: none)

  // 左图
  draw.circle(P(212, 160), radius: 4, fill: white, stroke: 1.2pt + black)
  draw.line(P(212, 160), P(126, 96), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.65, fill: black))
  eye(88, 90)
  draw.content(P(126, 96), anchor: "west", text(size: 15pt)[V])
  draw.line(P(212, 160), P(278, 92), stroke: 1.4pt + black)
  draw.content(P(296, 82), anchor: "west", text(size: 15pt)[R])
  rrect(258, 122, 38, 38, -0.55, rgb(90, 90, 90))
  draw.circle(P(252, 138), radius: 21, fill: none, stroke: (paint: black, thickness: 1.2pt, dash: (4pt, 3pt)))
  // 绿色小弧
  let arc = ()
  for i in range(8) {
    let a = (30 + 55 * i / 7) * calc.pi / 180
    arc.push(P(212 + 44 * calc.cos(a), 160 + 44 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.4pt + green)

  // 右图
  draw.circle(P(632, 160), radius: 4, fill: white, stroke: 1.2pt + black)
  draw.line(P(632, 160), P(548, 96), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.65, fill: black))
  eye(512, 90)
  draw.content(P(548, 96), anchor: "west", text(size: 15pt)[V])
  draw.line(P(632, 160), P(712, 90), stroke: 1.4pt + black)
  draw.content(P(722, 82), anchor: "west", text(size: 15pt)[R])
  draw.circle(P(712, 90), radius: 20, fill: none, stroke: (paint: rgb(200, 30, 40), thickness: 1.4pt, dash: (4pt, 3pt)))
  rrect(752, 52, 38, 38, -0.55, rgb(90, 90, 90))

  // 底部绿色分隔线
  draw.line(P(14, 252), P(836, 252), stroke: 5pt + rgb(0, 71, 49))
})
