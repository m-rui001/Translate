// ============================================================
// 图 33-4：三幅多边形区域与球/椭球截面的相交示意（849×249 像素）
// 浅绿圆/椭圆链沿左下—右上排列，灰色多边形为区域边界，白线为截面。
// ============================================================
#set page(width: 849pt, height: 249pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let paleg = rgb(210, 228, 190)
#let gray = rgb(190, 190, 190)
#let pale = rgb(200, 230, 180)

#let ellipse(pos, radius: (1, 1), fill: none, stroke: none) = {
  let (cx, cy) = pos; let (rx, ry) = radius
  let pts = ()
  for i in range(36) { let a = i * 10deg; pts.push((cx + calc.cos(a) * rx, cy + calc.sin(a) * ry)) }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 249), fill: white, stroke: none)
  // 三个面板框
  for (ox, w) in ((24, 260), (300, 260), (576, 250)) {
    draw.rect(P(ox, 26), P(ox + w, 210), fill: rgb(215, 215, 215), stroke: 1pt + rgb(120, 120, 120))
  }
  // ---- 面板 1：大圆 + 多边形 ----
  draw.line(..(P(40, 40), P(250, 40), P(250, 120), P(150, 195), P(40, 195)), close: true, fill: gray, stroke: 1.5pt + black)
  ellipse(P(150, 100), radius: (95, 62), fill: paleg.transparentize(25%), stroke: 1.2pt + rgb(90, 140, 70))
  // 绿色圆 + 内部小圆
  draw.circle(P(168, 118), radius: 42, fill: pale.transparentize(20%), stroke: 1.2pt + rgb(90, 140, 70))
  draw.circle(P(168, 118), radius: 22, fill: none, stroke: 1pt + rgb(90, 140, 70))
  // 左下小圆
  draw.circle(P(96, 150), radius: 16, fill: pale.transparentize(20%), stroke: 1.2pt + rgb(90, 140, 70))
  draw.line(P(24, 26), P(250, 210), stroke: 1.2pt + white)

  // ---- 面板 2：斜向细长多边形 + 圆链 ----
  draw.line(..(P(330, 40), P(470, 40), P(470, 120), P(430, 195), P(330, 195)), close: true, fill: gray, stroke: 1.5pt + black)
  for k in range(5) {
    draw.circle(P(396 + k * 18, 96 - k * 6), radius: 20, fill: pale.transparentize(20%), stroke: 1.2pt + rgb(90, 140, 70))
  }
  draw.line(P(300, 26), P(556, 205), stroke: 1.2pt + white)

  // ---- 面板 3：多边形 + 椭圆簇 ----
  draw.line(..(P(610, 40), P(800, 40), P(800, 110), P(760, 190), P(610, 190)), close: true, fill: gray, stroke: 1.5pt + black)
  ellipse(P(700, 100), radius: (95, 58), fill: paleg.transparentize(25%), stroke: 1.2pt + rgb(90, 140, 70))
  draw.circle(P(712, 105), radius: 34, fill: pale.transparentize(20%), stroke: 1.2pt + rgb(90, 140, 70))
  draw.circle(P(660, 132), radius: 22, fill: pale.transparentize(20%), stroke: 1.2pt + rgb(90, 140, 70))
  draw.line(P(576, 26), P(812, 200), stroke: 1.2pt + white)

  draw.line(P(14, 232), P(836, 232), stroke: 4pt + rgb(0, 71, 49))
})
