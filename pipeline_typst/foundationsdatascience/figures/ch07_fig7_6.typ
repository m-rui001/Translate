// 图 7.6：最小割/社区检测的流网络构造（边节点、顶点节点与 s、t）
#set page(width: 13cm, height: 10.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 970.0
#let PH = 767.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#let node(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 48 * u, fill: white, stroke: 1.2pt)
  draw.content(P(cx, cy), anchor: "center", text(size: 15pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 节点坐标
  let s = (60, 360)
  let t = (910, 360)
  let e1 = (335, 85)    // [u,v]
  let e2 = (335, 225)   // [v,w]
  let e3 = (335, 555)   // [w,x]
  let vu = (625, 85)
  let vv = (625, 225)
  let vw = (625, 485)
  let vx = (625, 630)

  // s 出发的三条边
  draw.line(P(..s), P(305, 110), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(..s), P(305, 235), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(..s), P(305, 535), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.content(P(205, 195), anchor: "center", text(size: 15pt)[$1$])
  draw.content(P(205, 285), anchor: "center", text(size: 15pt)[$1$])
  draw.content(P(205, 415), anchor: "center", text(size: 15pt)[$1$])

  // 边节点 → 顶点节点（∞）
  let inf-edges = (
    (383, 100, 577, 85),    // e1→u
    (383, 110, 580, 210),   // e1→v
    (383, 225, 577, 225),   // e2→v
    (395, 260, 590, 470),   // e2→w
    (383, 545, 585, 485),   // e3→w
    (383, 565, 580, 625),   // e3→x
  )
  for (x1, y1, x2, y2) in inf-edges {
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  }
  // ∞ 标注
  for (x, y) in ((475, 62), (475, 135), (505, 200), (500, 345), (495, 545), (500, 625)) {
    draw.content(P(x, y), anchor: "center", text(size: 22pt)[$infinity$])
  }

  // 顶点节点 → t（λ）
  draw.line(P(673, 85), P(885, 335), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(673, 225), P(885, 350), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(673, 485), P(885, 365), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(673, 630), P(885, 385), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.8))
  for (x, y) in ((780, 210), (790, 300), (795, 400), (800, 520)) {
    draw.content(P(x, y), anchor: "center", text(size: 18pt)[$lambda$])
  }

  // 节点绘制
  node(..s, [$s$])
  node(..t, [$t$])
  node(..e1, [$[u, v]$])
  node(..e2, [$[v, w]$])
  node(..e3, [$[w, x]$])
  node(..vu, [$u$])
  node(..vv, [$v$])
  node(..vw, [$w$])
  node(..vx, [$x$])

  // 虚线分界与标注
  draw.line(P(180, 20), P(180, 750), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.line(P(820, 20), P(820, 750), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.bezier(P(220, 30), P(380, 230), P(500, 290), P(570, 420), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.bezier(P(570, 420), P(700, 550), P(760, 640), P(880, 740), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.content(P(350, 700), anchor: "center", text(size: 16pt)[边])
  draw.content(P(650, 730), anchor: "center", text(size: 16pt)[顶点])
})
