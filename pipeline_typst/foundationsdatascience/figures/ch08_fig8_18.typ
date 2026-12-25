// 图 8.18：从 u 到 t 的距离及以 t 为圆心、半径 k/2 的球（含 Ω(k²) 个顶点）
#set page(width: 14cm, height: 6.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1568.0
#let PH = 739.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 大圆（以 t 为圆心，半径 k/2）
  let t = (735, 360)
  draw.circle(P(..t), radius: 370 * u, stroke: 1.2pt)

  // 线段 u—t、u—v、t—v
  let uu = (30, 360)
  let v = (890, 60)
  draw.line(P(..uu), P(..t), stroke: 1.2pt)
  draw.line(P(..uu), P(..v), stroke: 1.2pt)
  draw.line(P(..t), P(..v), stroke: 1.2pt)

  // 标签
  draw.content(P(30, 400), anchor: "center", text(size: 16pt)[$u$])
  draw.content(P(735, 400), anchor: "center", text(size: 16pt)[$t$])
  draw.content(P(555, 405), anchor: "center", text(size: 16pt)[$k$])
  draw.content(P(560, 270), anchor: "center", text(size: 16pt)[$< 3 k \/ 2$])
  draw.content(P(880, 240), anchor: "center", text(size: 16pt)[$k \/ 2$])

  // 右下方说明与箭头
  draw.content(P(1330, 530), anchor: "center", text(size: 13pt)[
    $Omega(k^2)$ vertices at \
    distance $k\/2$ from $t$
  ])
  draw.line(P(1105, 520), P(935, 510), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.8))
})
