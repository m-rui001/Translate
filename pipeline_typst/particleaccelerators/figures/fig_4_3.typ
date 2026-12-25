// 图 4.3  三维场/势曲面与相应的二维等值线（左：曲面；右：闭合等值线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.31cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 117
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#5a2d9c")
#let orange = rgb("#e08a20")
#let yellow = rgb("#f0c820")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：三维曲面（双曲抛物面/鞍形，带状颜色）
  let cx = 80
  let cy = 66
  // 网格线形成鞍形
  for k in range(-5, 6) {
    let pts = ()
    for j in range(-5, 6) {
      let x = cx + j * 6.5
      let y = cy - k * 5 + 0.12 * j * j - 0.15 * k * k + 0.05 * j * k
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: if calc.rem(k, 2) == 0 { orange } else { purple }, thickness: 0.5pt))
    let pts2 = ()
    for j in range(-5, 6) {
      let x = cx + j * 6.5
      let y = cy + k * 5 + 0.12 * j * j - 0.15 * k * k - 0.05 * j * k
      pts2.push(P(x, y))
    }
    draw.line(..pts2, stroke: (paint: if calc.rem(k, 2) == 0 { yellow } else { purple }, thickness: 0.4pt))
  }
  draw.content(P(80, 110), anchor: "center", text(4pt)[$Z$ [m]])
  draw.content(P(80, 8), anchor: "center", text(4pt)[$X$ [m]])
  // 右：闭合等值线
  draw.rect(P(178, 18), P(304, 100), stroke: 0.4pt, fill: none)
  let c2 = (160, 66)
  for k in range(1, 6) {
    let rx = k * 11
    let ry = k * 9
    let pts = ()
    for j in range(37) {
      let a = j / 36 * 2 * calc.pi
      let r2 = 1 + 0.12 * calc.sin(2 * a)
      pts.push(P(c2.at(0) + rx * r2 * calc.cos(a), c2.at(1) + ry * r2 * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: (purple, rgb("#8a3fa8"), orange, yellow, yellow).at(k - 1), thickness: 0.65pt))
  }
  draw.content(P(240, 110), anchor: "center", text(4pt)[$X$ [m]])
})
