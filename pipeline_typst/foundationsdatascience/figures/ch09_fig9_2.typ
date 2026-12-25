// 图 9.2：因果图（原因 causes → 疾病 diseases → 症状 symptoms）
#set page(width: 10cm, height: 9.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 810.0
#let PH = 739.0
#let u = 10cm / PW
#let P(x, y) = (x * u, -y * u)

#let node(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 98 * u, fill: white, stroke: 1.2pt)
  draw.content(P(cx, cy), anchor: "center", text(size: 21pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let c1 = (105, 115)
  let c2 = (455, 115)
  let d1 = (105, 355)
  let d2 = (455, 355)
  let s1 = (105, 620)
  let s2 = (455, 620)

  // 因果箭头
  draw.line(P(105, 213), P(105, 257), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(365, 160), P(180, 315), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(455, 213), P(455, 257), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(170, 400), P(370, 555), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(455, 453), P(455, 522), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))

  node(..c1, [$C_1$])
  node(..c2, [$C_2$])
  node(..d1, [$D_1$])
  node(..d2, [$D_2$])
  node(..s1, [$S_1$])
  node(..s2, [$S_2$])

  // 行标签
  draw.content(P(685, 115), anchor: "center", text(size: 16pt)[原因])
  draw.content(P(685, 355), anchor: "center", text(size: 16pt)[疾病])
  draw.content(P(685, 620), anchor: "center", text(size: 16pt)[症状])
})
