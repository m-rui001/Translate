// ============================================================
// 图 11-2：光在表面上的反射/折射与透射率 0.7
// 斜入射线（黑）、反射灰箭头与透射灰箭头交于条纹表面带。
// 坐标沿用原图 849×264 像素。
// ============================================================
#set page(width: 849pt, height: 264pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(120, 120, 120)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 264), fill: white, stroke: none)

  // 黑色条纹表面带
  let bx0 = 300; let bx1 = 700; let by0 = 110; let by1 = 124
  draw.rect(P(bx0, by0), P(bx1, by1), fill: rgb(20, 20, 20), stroke: none)
  // 白色斜条纹
  for k in range(16) {
    let x = bx0 + 20 + k * 25
    draw.line(P(x, by1), P(x + 12, by0), stroke: 4pt + white)
  }
  // 条纹上的 0.7 标签
  draw.content(P(bx1 - 10, (by0 + by1) / 2), anchor: "east", text(size: 12pt, fill: white)[0.7])

  // 三条光线：入射（黑，左上）、反射（灰，右上）、透射（灰，右下）
  let O = (440, 112)
  draw.line(P(325, 22), P(O.at(0), O.at(1)), stroke: 3pt + black)
  draw.line(P(O.at(0), O.at(1)), P(552, 20), stroke: 2.2pt + gray, mark: (end: "stealth", scale: 0.75, fill: gray))
  draw.line(P(O.at(0), O.at(1)), P(538, 204), stroke: 2.2pt + gray, mark: (end: "stealth", scale: 0.75, fill: gray))

  draw.line(P(14, 236), P(836, 236), stroke: 4pt + rgb(0, 71, 49))
})
