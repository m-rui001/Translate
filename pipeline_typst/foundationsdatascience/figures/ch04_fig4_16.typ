// 图 4.16：三幅图（自左向右在 u 处不断增加分支）
#set page(width: 15cm, height: 3.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1383.0
#let PH = 308.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#let node(x, y) = draw.circle(P(x, y), radius: 20 * u, fill: black)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左图：三个点的路径
  node(40, 170)
  node(160, 170)
  node(280, 170)
  draw.line(P(60, 170), P(140, 170), stroke: 1.2pt)
  draw.line(P(180, 170), P(260, 170), stroke: 1.2pt)
  draw.content(P(178, 130), anchor: "center", text(size: 20pt)[$u$])
  draw.content(P(278, 130), anchor: "center", text(size: 20pt)[$v$])

  // 中图：u 处多一个上方分支
  node(530, 120)
  node(630, 230)
  node(525, 350)
  node(730, 230)
  draw.line(P(545, 135), P(615, 215), stroke: 1.2pt)
  draw.line(P(540, 335), P(615, 245), stroke: 1.2pt)
  draw.line(P(650, 230), P(710, 230), stroke: 1.2pt)
  draw.content(P(648, 190), anchor: "center", text(size: 20pt)[$u$])
  draw.content(P(735, 190), anchor: "center", text(size: 20pt)[$v$])

  // 右图：再向分枝上延伸一个点
  node(890, 35)
  node(980, 105)
  node(1055, 200)
  node(1005, 340)
  node(1190, 200)
  draw.line(P(905, 55), P(960, 90), stroke: 1.2pt)
  draw.line(P(995, 125), P(1040, 180), stroke: 1.2pt)
  draw.line(P(1045, 335), P(1055, 225), stroke: 1.2pt)
  draw.line(P(1080, 200), P(1170, 200), stroke: 1.2pt)
  draw.content(P(1078, 160), anchor: "center", text(size: 20pt)[$u$])
  draw.content(P(1185, 160), anchor: "center", text(size: 20pt)[$v$])
})
