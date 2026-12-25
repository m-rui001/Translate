// 图 4.18  四面板相空间图（彩虹色同心等值线，e=0.1/0.2/0,1/0,2 情形）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 10.04cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 252
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let cols = (rgb("#5a2d9c"), rgb("#7a48b8"), rgb("#aa76d2"), rgb("#d0a0c0"), rgb("#f0b888"), rgb("#f6cc58"), rgb("#e07020"))
#let panel(ox, oy, title) = {
  draw.rect(P(ox, oy), P(ox + 148, oy + 110), stroke: 0.4pt, fill: none)
  let cx = ox + 74
  let cy = oy + 55
  for k in range(1, 10) {
    let rx = k * 7.2
    let ry = k * 5.4
    let pts = ()
    for j in range(37) {
      let a = j / 36 * 2 * calc.pi
      let r2 = 1 + 0.16 * calc.sin(2 * a + 0.6)
      pts.push(P(cx + rx * r2 * calc.cos(a), cy + ry * r2 * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: cols.at(calc.rem(k, 7)), thickness: 0.55pt))
  }
  draw.content(P(ox + 74, oy - 5), anchor: "center", text(4pt)[#title])
  draw.content(P(ox + 6, oy + 104), anchor: "west", text(3.5pt)[$X_("Lab")$])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(8, 18, [e = 0.1])
  panel(172, 18, [e = 0.2])
  panel(8, 140, [e = 0,1])
  panel(172, 140, [e = 0,2])
  draw.content(P(10, 8), anchor: "west", text(4pt)[Zgoubi ...])
})
