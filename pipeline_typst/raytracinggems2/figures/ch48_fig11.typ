// ============================================================
// 图 48-11：空间网格分层（粗到细）示意（849×414 像素）
// 中心蓝格为最细层，外圈浅绿/浅黄/浅橙为逐级加粗的格子。
// ============================================================
#set page(width: 849pt, height: 414pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let peach = rgb(250, 225, 195)
#let yellow = rgb(250, 245, 190)
#let green = rgb(215, 235, 200)
#let blue = rgb(160, 175, 225)

#let col-fill(c, r) = {
  // 以中心 (列4, 行5) 为基准的分层填色
  let dx = calc.abs(c - 4)
  let dy = calc.abs(r - 5)
  if dx == 0 and dy == 0 { blue }
  else if dx <= 1 and dy <= 1 { if dx == 1 and dy == 0 { green.lighten(12%) } else { green } }
  else if dx <= 2 and dy <= 2 { yellow }
  else { peach }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 414), fill: white, stroke: none)
  let xs = (254, 291, 329, 367, 404, 441, 479, 517, 554, 596)
  let ys = (15, 68, 121, 159, 183, 207, 254, 277, 327, 383, 412)
  for r in range(ys.len() - 1) {
    for c in range(xs.len() - 1) {
      draw.rect(P(xs.at(c), ys.at(r)), P(xs.at(c + 1), ys.at(r + 1)),
        fill: col-fill(c, r), stroke: 1.2pt + rgb(90, 90, 90))
    }
  }
  // 底部绿色分隔线
  draw.line(P(14, 395), P(836, 395), stroke: 5pt + rgb(0, 71, 49))
})
