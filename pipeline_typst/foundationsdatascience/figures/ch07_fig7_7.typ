// 图 7.7：社区内边与顶点在 s-t 割网络中的表示
#set page(width: 15cm, height: 10.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1098.0
#let PH = 781.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // s 与 t
  let s = (75, 290)
  let t = (1020, 295)
  draw.circle(P(..s), radius: 48 * u, fill: white, stroke: 1.2pt)
  draw.content(P(..s), anchor: "center", text(size: 18pt)[$s$])
  draw.circle(P(..t), radius: 48 * u, fill: white, stroke: 1.2pt)
  draw.content(P(..t), anchor: "center", text(size: 18pt)[$t$])

  // 右上社区
  draw.circle(P(830, 150), radius: 145 * u, stroke: 1.1pt)
  // 左下社区
  draw.circle(P(320, 555), radius: 175 * u, stroke: 1.1pt)

  // 社区内的小顶点（空心圆）
  let top-v = ((710, 75), (820, 55), (800, 105), (725, 150), (720, 225), (805, 230), (770, 235))
  let bot-v = ((290, 415), (385, 430), (415, 405), (310, 445), (245, 505), (335, 515), (375, 535), (285, 555))
  for p in top-v + bot-v {
    draw.circle(P(..p), radius: 12 * u, fill: white, stroke: 1.2pt)
  }
  // 小顶点间的内部边
  draw.line(P(..top-v.at(0)), P(..top-v.at(3)), stroke: 1.2pt)
  draw.line(P(..top-v.at(3)), P(..top-v.at(5)), stroke: 1.2pt)
  draw.line(P(..top-v.at(1)), P(..top-v.at(2)), stroke: 1.2pt)
  draw.line(P(..top-v.at(2)), P(..top-v.at(4)), stroke: 1.2pt)
  draw.line(P(..bot-v.at(0)), P(..bot-v.at(3)), stroke: 1.2pt)
  draw.line(P(..bot-v.at(3)), P(..bot-v.at(4)), stroke: 1.2pt)
  draw.line(P(..bot-v.at(1)), P(..bot-v.at(2)), stroke: 1.2pt)
  draw.line(P(..bot-v.at(2)), P(..bot-v.at(6)), stroke: 1.2pt)
  draw.line(P(..bot-v.at(5)), P(..bot-v.at(7)), stroke: 1.2pt)

  // s 发出的边与 t 收到的边（示意）
  for p in ((710, 75), (725, 150), (800, 105), (805, 230)) {
    draw.line(P(..s), P(p.at(0) - 10, p.at(1)), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  }
  for p in ((290, 415), (385, 430), (310, 445), (245, 505)) {
    draw.line(P(..s), P(p.at(0) - 10, p.at(1)), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  }
  for p in ((800, 105), (770, 235), (805, 230)) {
    draw.line(P(p.at(0) + 10, p.at(1)), P(t.at(0) - 40, t.at(1) - 5), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  }
  for p in ((375, 535), (335, 515), (375, 535)) {
    draw.line(P(p.at(0) + 10, p.at(1)), P(t.at(0) - 40, t.at(1) + 5), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  }

  // 标签 1、λ、cut、说明
  draw.content(P(290, 160), anchor: "center", text(size: 22pt)[$1$])
  draw.content(P(960, 190), anchor: "center", text(size: 22pt)[$lambda$])
  draw.content(P(560, 295), anchor: "center", text(size: 20pt)[$infinity$])
  draw.line(P(420, 30), P(400, 200), P(520, 480), P(640, 640), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.bezier(P(420, 30), P(400, 200), P(480, 400), P(640, 640), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.content(P(650, 660), anchor: "center", text(size: 22pt)[割])
  draw.content(P(390, 745), anchor: "center", text(size: 18pt)[
    社区内的\
    边与顶点
  ])
})
