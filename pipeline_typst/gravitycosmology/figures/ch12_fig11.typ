// 图 12.11：红移 10 时达到真空衰变临界质量范围的黑洞的气泡渗流过程示意图
#set page(width: 12cm, height: (12 * 236 / 544) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 544
#let H = 236
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // z 轴
  draw.line(P(110, 230), P(110, 30), stroke: 1pt + ink)
  draw.content(P(110, 20), text(size: 12pt)[$z$])
  draw.content(P(95, 60), anchor: "east", text(size: 12pt)[$0$])
  draw.content(P(95, 135), anchor: "east", text(size: 12pt)[$-5$])
  draw.line(P(0, 200), P(540, 200), stroke: 0.7pt + ink)
  // 三段向上的抛物线弧（气泡渗流）
  let arcs = ((0, 110, 110, 0), (110, 225, 115, 0), (225, 335, 110, 10), (335, 440, 105, 0), (440, 530, 90, 0))
  for (xa, xb, xm, lift) in arcs {
    // 左半支
    draw.catmull(P(xa, 150), P((xa + xm) / 2, 75 + lift * 0.4), P(xm, 50 + lift), stroke: 1.4pt + ink)
    // 右半支
    draw.catmull(P(xm, 50 + lift), P((xb + xm) / 2, 75 + lift * 0.4), P(xb, 150), stroke: 1.4pt + ink)
  }
  // 红色叉号（临界质量气泡）
  draw.line(P(170, 52), P(186, 68), stroke: 1.4pt + ink)
  draw.line(P(186, 52), P(170, 68), stroke: 1.4pt + ink)
})
