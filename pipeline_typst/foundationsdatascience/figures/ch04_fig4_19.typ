// 图 4.19：同一拓扑的无向图（左）与有向无环图（右）
#set page(width: 13cm, height: 7.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 980.0
#let PH = 562.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#let node(x, y, lab) = {
  draw.circle(P(x, y), radius: 68 * u, fill: white, stroke: 1.2pt)
  draw.content(P(x, y), anchor: "center", text(size: 20pt)[$#lab$])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图：无向图 ----------
  let E = (190, 95)
  let D = (88, 235)
  let C = (292, 232)
  let A = (88, 450)
  let B = (292, 450)
  // 边
  draw.line(P(..E), P(..D), stroke: 1.2pt)
  draw.line(P(..E), P(..C), stroke: 1.2pt)
  draw.line(P(..D), P(..C), stroke: 1.2pt)
  draw.line(P(..D), P(..A), stroke: 1.2pt)
  draw.line(P(..C), P(..B), stroke: 1.2pt)
  draw.line(P(..A), P(..B), stroke: 1.2pt)
  node(..E, "E")
  node(..D, "D")
  node(..C, "C")
  node(..A, "A")
  node(..B, "B")

  // ---------- 右图：有向无环图 ----------
  let D2 = (665, 235)
  let C2 = (880, 225)
  let A2 = (665, 450)
  let B2 = (880, 450)
  // 有向边
  draw.line(P(..C2), P(..D2), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(..D2), P(..A2), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(..A2), P(..B2), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(..A2), P(..C2), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(..B2), P(..C2), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  node(..D2, "D")
  node(..C2, "C")
  node(..A2, "A")
  node(..B2, "B")
})
