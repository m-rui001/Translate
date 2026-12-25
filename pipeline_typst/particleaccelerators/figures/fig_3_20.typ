// 图 3.20  三维曲面与二维投影（红色曲面/等高线图）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 5.01cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 136
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：三维曲面（透视） =====
  draw.line(P(12, 74), P(142, 82), stroke: (paint: rgb("#333"), thickness: 0.5pt))
  draw.line(P(12, 98), P(142, 106), stroke: (paint: rgb("#333"), thickness: 0.5pt))
  draw.line(P(12, 74), P(12, 118), stroke: 0.5pt)
  draw.line(P(142, 82), P(142, 126), stroke: 0.5pt)
  // 红色曲面：顶点在左、向右展开的圆锥面
  let top = ()
  let bot = ()
  for k in range(21) {
    let t = k / 20
    let x = 20 + t * 110
    let y = 82 + t * 12
    let h = 12 * t + 4
    top.push(P(x, y - h))
    bot.push(P(x, y + h))
  }
  draw.line(..top, stroke: (paint: red, thickness: 0.8pt))
  draw.line(..bot, stroke: (paint: red, thickness: 0.8pt))
  for k in range(1, 5) {
    let t = k / 5
    let x = 20 + t * 110
    let y = 82 + t * 12
    let h = 12 * t + 4
    draw.line(P(x, y - h), P(x, y + h), stroke: (paint: red, thickness: 0.4pt))
  }
  draw.content(P(80, 36), anchor: "center", text(5pt)[$R$ [m]])
  draw.content(P(40, 132), anchor: "center", text(4.5pt)[$X_("Lab")$])
  // ===== 右：二维投影 =====
  draw.rect(P(180, 22), P(320, 120), stroke: 0.5pt, fill: none)
  // 红色实心区域（右端尖）
  let poly = ()
  for k in range(11) {
    let t = k / 10
    let x = 220 + t * 88
    let y = 70 - 30 * (1 - t) * (1 - t)
    poly.push(P(x, y))
  }
  for k in range(11) {
    let t = 1 - k / 10
    let x = 220 + t * 88
    let y = 70 + 30 * (1 - t) * (1 - t)
    poly.push(P(x, y))
  }
  draw.line(..poly, close: true, fill: red, stroke: none)
  // 黄色扇形弧线
  let arc = ()
  for k in range(21) {
    let a = (-38 + k * 3.8) * calc.pi / 180
    arc.push(P(236 + 54 * calc.cos(a), 64 + 46 * calc.sin(a)))
  }
  draw.line(..arc, stroke: (paint: rgb("#e0b020"), thickness: 0.6pt))
  draw.content(P(250, 12), anchor: "center", text(4.5pt)[$X_("Lab")$ [m]])
  draw.content(P(170, 70), anchor: "center", text(4.5pt, rotate(-90deg)[$Y_("Lab")$ [m]]))
})
