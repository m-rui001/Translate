// 图 7.1：内层簇与环状外层簇的点分布
#set page(width: 11cm, height: 10.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 490.0
#let PH = 517.0
#let u = 11cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 外层环：均匀分布的约 42 个点（半径 200 左右，带轻微抖动）
  let cx = 245
  let cy = 265
  for i in range(42) {
    let ang = i / 42 * 2 * calc.pi
    let r = 200 + 10 * calc.sin(i * 2.7)
    let x = cx + r * calc.cos(ang) * 1.0
    let y = cy + r * calc.sin(ang) * 1.02
    draw.circle(P(x, y), radius: 6.5 * u, fill: black)
  }

  // 内层小簇：9 个紧密点
  let inner = (
    (-32, -15), (-8, -24), (14, -22), (28, -8), (25, 10),
    (8, 22), (-10, 24), (-27, 12), (-2, -2),
  )
  for (dx, dy) in inner {
    draw.circle(P(cx + dx, cy + dy), radius: 6.5 * u, fill: black)
  }

  // 标签：A 指向内层簇，B 指向外层环
  draw.content(P(133, 255), anchor: "center", text(size: 22pt)[$A$])
  draw.content(P(270, 32), anchor: "center", text(size: 22pt)[$B$])
})
