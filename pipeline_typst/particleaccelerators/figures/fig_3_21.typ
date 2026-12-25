// 图 3.21  圆形孔径内的彩色同心轨道环（紫—橙渐变）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 9.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 213
#let H = 188
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框
  draw.rect(P(16, 22), P(202, 172), stroke: (paint: black, thickness: 0.5pt), fill: none)
  let cx = 111
  let cy = 96
  // 多层彩色同心圆族（由内向外紫→橙→黄）
  let cols = (
    rgb("#5a2d9c"), rgb("#6a3aa8"), rgb("#7a48b8"), rgb("#8a56c4"), rgb("#9a66cc"),
    rgb("#aa76d2"), rgb("#b886d6"), rgb("#c496d0"), rgb("#d0a0c0"), rgb("#dca8b0"),
    rgb("#e8b0a0"), rgb("#f0b888"), rgb("#f4c070"), rgb("#f6cc58"), rgb("#f8d840")
  )
  for k in range(15) {
    let r2 = 8 + k * 5.2
    let pts = ()
    for j in range(49) {
      let a = j / 48 * 2 * calc.pi
      pts.push(P(cx + r2 * calc.cos(a), cy + r2 * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: cols.at(k), thickness: 0.7pt))
  }
  // 刻度与轴标签
  for k in range(11) {
    let t = k / 10
    draw.line(P(16 + t * 186, 172), P(16 + t * 186, 167), stroke: 0.4pt)
    draw.content(P(16 + t * 186, 181), anchor: "center", text(4.5pt)[#(-1 + t * 2)])
    draw.line(P(16, 172 - t * 150), P(21, 172 - t * 150), stroke: 0.4pt)
    draw.content(P(11, 172 - t * 150), anchor: "east", text(4.5pt)[#(-1 + t * 2)])
  }
  draw.content(P(110, 200), anchor: "center", text(5pt)[$X_("Lab")$ [m]])
  draw.content(P(4, 96), anchor: "center", text(5pt, rotate(-90deg)[$Y_("Lab")$ [m]]))
  draw.content(P(20, 12), anchor: "west", text(4pt)[Zgoubi ...])
})
