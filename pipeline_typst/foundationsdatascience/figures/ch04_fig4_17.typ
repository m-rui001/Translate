// 图 4.17：三幅图与对应图注（Figure 4.16），以及 (a)(b)(c) 三组四节点网络
#set page(width: 15cm, height: 13.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1363.0
#let PH = 1226.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#let node(x, y) = draw.circle(P(x, y), radius: 20 * u, fill: black)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部三幅图 ----------
  node(40, 150)
  node(160, 150)
  node(280, 150)
  draw.line(P(60, 150), P(140, 150), stroke: 1.2pt)
  draw.line(P(180, 150), P(260, 150), stroke: 1.2pt)
  draw.content(P(178, 110), anchor: "center", text(size: 20pt)[$u$])
  draw.content(P(278, 110), anchor: "center", text(size: 20pt)[$v$])

  node(530, 85)
  node(630, 200)
  node(525, 330)
  node(730, 200)
  draw.line(P(545, 100), P(615, 185), stroke: 1.2pt)
  draw.line(P(540, 315), P(615, 215), stroke: 1.2pt)
  draw.line(P(650, 200), P(710, 200), stroke: 1.2pt)
  draw.content(P(648, 160), anchor: "center", text(size: 20pt)[$u$])
  draw.content(P(735, 160), anchor: "center", text(size: 20pt)[$v$])

  node(890, 20)
  node(980, 90)
  node(1055, 185)
  node(1005, 320)
  node(1190, 185)
  draw.line(P(905, 40), P(960, 75), stroke: 1.2pt)
  draw.line(P(995, 110), P(1040, 165), stroke: 1.2pt)
  draw.line(P(1045, 315), P(1055, 210), stroke: 1.2pt)
  draw.line(P(1080, 185), P(1170, 185), stroke: 1.2pt)
  draw.content(P(1078, 145), anchor: "center", text(size: 20pt)[$u$])
  draw.content(P(1185, 145), anchor: "center", text(size: 20pt)[$v$])

  // 图注
  draw.content(P(150, 390), anchor: "north-west", text(size: 22pt)[
    *Figure 4.16:* Three graphs
  ])

  // ---------- (a)(b)(c) 三组四节点网络 ----------
  let xs = (540, 750, 960, 1170)
  for r in range(3) {
    let y = 650 + r * 210
    let edges = if r == 0 { ((1, 2), (2, 3)) } else if r == 1 { ((0, 1), (1, 2), (2, 3)) } else { ((1, 2), (2, 3)) }
    for i in range(4) {
      draw.circle(P(xs.at(i), y), radius: 62 * u, fill: white, stroke: 1.1pt)
      draw.content(P(xs.at(i), y), anchor: "center", text(size: 20pt)[#(i + 1)])
    }
    for (i, j) in edges {
      draw.line(P(xs.at(i) + 62, y), P(xs.at(j) - 62, y), stroke: 1.1pt)
    }
    if r == 2 {
      // 2 与 4 上方的旁路边
      draw.line(P(xs.at(1), y - 62), P(xs.at(1), y - 145), P(xs.at(3), y - 145), P(xs.at(3), y - 62), stroke: 1.1pt)
    }
    draw.content(P(400, y), anchor: "center", text(size: 20pt)[$(#(r + 1))$])
  }
})
