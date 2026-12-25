// ============================================================
// 图 12-3：线性形变（左）与线性矩阵插值、两者组合（右）
// 橙色方块表示物体在两端时刻的姿态，虚线箭头表示运动路径；
// 中间为 ⊗ 与 = 组合符号。坐标沿用原图 849×367 像素。
// ============================================================
#set page(width: 849pt, height: 367pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let orange = rgb(245, 150, 25)

// 旋转方块（deg 为顺时针角，屏幕 y 向下）
#let rot-square(cx, cy, s, deg) = {
  let pts = ()
  for (dx, dy) in ((-s, -s), (s, -s), (s, s), (-s, s)) {
    let a = deg * calc.pi / 180
    let x = cx + dx * calc.cos(a) - dy * calc.sin(a)
    let y = cy + dx * calc.sin(a) + dy * calc.cos(a)
    pts += (P(x, y),)
  }
  draw.line(..pts, close: true, fill: orange, stroke: none)
}

// 虚线箭头
#let darrow(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1.8pt, dash: (4pt, 3pt)),
    mark: (end: "stealth", scale: 0.7, fill: black))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 367), fill: white, stroke: none)

  // ---- 左：平移（线性形变）----
  rot-square(155, 84, 43, 0)
  rot-square(155, 258, 43, 0)
  darrow(148, 232, 148, 120)

  // ⊗
  draw.content(P(300, 150), anchor: "center", text(size: 34pt)[⊗])

  // ---- 中：旋转（线性矩阵插值）----
  rot-square(420, 84, 43, -22)
  rot-square(420, 258, 43, 12)
  darrow(448, 232, 452, 118)

  // =
  draw.content(P(538, 150), anchor: "center", text(size: 34pt)[=])

  // ---- 右：两者组合（二次运动路径）----
  rot-square(655, 84, 43, -20)
  rot-square(655, 258, 43, 14)
  // 弯曲的虚线箭头
  let arc = ()
  for i in range(25) {
    let t = i / 24
    let x = 640 + 24 * calc.sin(t * calc.pi * 0.9)
    let y = 230 - 110 * t
    arc += (P(x, y),)
  }
  draw.line(..arc, stroke: (paint: black, thickness: 1.8pt, dash: (4pt, 3pt)), mark: (end: "stealth", scale: 0.7, fill: black))

  draw.line(P(14, 345), P(836, 345), stroke: 4pt + rgb(0, 71, 49))
})
