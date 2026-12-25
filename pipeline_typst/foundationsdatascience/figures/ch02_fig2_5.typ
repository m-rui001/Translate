// 图 2.5：两个圆内点到中心/彼此的几何距离关系（(a) 单圆；(b) 双圆）
#set page(width: 16cm, height: 5.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1727.0
#let PH = 587.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (a) ----------
  let c1 = (220, 282)
  draw.circle(P(..c1), radius: 176 * u, stroke: 1.3pt)
  let top1 = (220, 106)
  let right1 = (393, 252)
  // 竖直与两条斜线
  draw.line(P(..c1), P(..top1), stroke: 1.2pt)
  draw.line(P(..top1), P(..right1), stroke: 1.3pt)
  draw.line(P(..c1), P(..right1), stroke: 1.3pt)
  // 两条水平虚线
  draw.line(P(20, 215), P(430, 215), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(20, 262), P(430, 262), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  // 标签
  draw.content(P(150, 180), anchor: "center", text(size: 17pt)[$sqrt(d)$])
  draw.content(P(368, 176), anchor: "center", text(size: 17pt)[$sqrt(2 d)$])
  draw.content(P(312, 315), anchor: "center", text(size: 17pt)[$sqrt(d)$])
  draw.content(P(210, 530), anchor: "center", text(size: 15pt)[$(a)$])

  // ---------- (b) ----------
  let p = (825, 292)
  let q = (1500, 292)
  let x = (825, 112)
  let z = (1500, 112)
  let y = (1640, 143)
  draw.circle(P(..p), radius: 176 * u, stroke: 1.3pt)
  draw.circle(P(..q), radius: 176 * u, stroke: 1.3pt)
  // 线段：x-z, x-y, p-q, q-z, q-y, y-z
  draw.line(P(..x), P(..z), stroke: 1.4pt)
  draw.line(P(..x), P(..y), stroke: 1.4pt)
  draw.line(P(..p), P(..q), stroke: 1.4pt)
  draw.line(P(..q), P(..z), stroke: 1.2pt)
  draw.line(P(..q), P(..y), stroke: 1.2pt)
  draw.line(P(..z), P(..y), stroke: 1.2pt)
  // 标签
  draw.content(P(825, 45), anchor: "center", text(size: 16pt)[$x$])
  draw.content(P(1163, 48), anchor: "center", text(size: 16pt)[$Delta$])
  draw.content(P(1163, 318), anchor: "center", text(size: 18pt)[$Delta$])
  draw.content(P(825, 322), anchor: "center", text(size: 18pt)[$p$])
  draw.content(P(770, 195), anchor: "center", text(size: 17pt)[$sqrt(d)$])
  draw.content(P(1160, 178), anchor: "center", text(size: 17pt)[$sqrt(Delta^2 + 2 d)$])
  draw.content(P(1500, 45), anchor: "center", text(size: 16pt)[$z$])
  draw.content(P(1500, 322), anchor: "center", text(size: 18pt)[$q$])
  draw.content(P(1688, 86), anchor: "center", text(size: 15pt)[$sqrt(2 d)$])
  draw.content(P(1690, 150), anchor: "center", text(size: 16pt)[$y$])
  draw.content(P(1130, 530), anchor: "center", text(size: 15pt)[$(b)$])
})
