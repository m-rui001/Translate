// =====================================================================
// 图 16.2  直流牵引供电分区：两座变电站 A/B、接触网、回流线与两列车
// 原图：fig_16_2.png（1087×331 px）。灰色分区 S01–S04，黑色接触线/回流线，
// 白色圆角列车框，底部 Mileage 箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 1087
#let H = 331
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Serif SC"), size: 6.4pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(1087, 331), fill: white, stroke: none)
  // 变电站
  let sub(x, t) = {
    draw.rect(P(x - 40, 0), P(x + 40, 82), fill: rgb("#e6e6e6"), stroke: 1.2pt + black)
    draw.content(P(x, 32), text(size: 7pt)[Sub-], anchor: "center")
    draw.content(P(x, 52), text(size: 7pt)[station #t], anchor: "center")
  }
  sub(232, [A]); sub(822, [B])
  // 分区灰带 S01–S04
  let zones = ((192, 300, [S01]), (382, 490, [S02]), (598, 706, [S03]), (790, 898, [S04]))
  for z in zones {
    draw.rect(P(z.at(0), 132), P(z.at(1), 278), fill: rgb("#d9d9d9"), stroke: none)
    draw.content(P((z.at(0) + z.at(1)) / 2, 264), text(size: 6pt, z.at(2)), anchor: "center")
  }
  // 接触线与回流线
  draw.line(P(192, 152), P(900, 152), stroke: 1.5pt + black)
  draw.line(P(192, 240), P(900, 240), stroke: 1.5pt + black)
  draw.content(P(316, 140), text(size: 6pt)[接触线], anchor: "center")
  draw.content(P(316, 228), text(size: 6pt)[回流线], anchor: "center")
  // 变电站引下线
  for x in (206, 258, 796, 848) {
    draw.line(P(x, 82), P(x, 152), stroke: 1.2pt + black)
  }
  draw.line(P(206, 152), P(206, 240), stroke: 1.2pt + black)
  draw.line(P(848, 240), P(848, 152), stroke: 1.2pt + black)
  // 馈线节点黑点
  for p in ((206, 152), (258, 152), (796, 152), (848, 152), (206, 240), (848, 240)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 4 * u, fill: black, stroke: none)
  }
  // 列车
  let train(cx, cy, t) = {
    draw.rect(P(cx - 38, cy - 24), P(cx + 38, cy + 24), fill: white, stroke: 1.3pt + black, radius: 14pt)
    draw.content(P(cx, cy), text(size: 7pt, t), anchor: "center")
  }
  train(478, 196, [列车 2]); train(668, 196, [列车 1])
  draw.line(P(478, 172), P(478, 152), stroke: 1.2pt + black)
  draw.line(P(478, 220), P(478, 240), stroke: 1.2pt + black)
  draw.line(P(668, 172), P(668, 152), stroke: 1.2pt + black)
  draw.line(P(668, 220), P(668, 240), stroke: 1.2pt + black)
  for p in ((478, 152), (478, 240), (668, 152), (668, 240)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 4 * u, fill: black, stroke: none)
  }
  // 底部里程箭头
  draw.line(P(196, 310), P(890, 310), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.6))
  draw.line(P(196, 302), P(196, 316), stroke: 1pt + black)
  draw.content(P(280, 328), text(size: 6.4pt, style: "italic")[里程], anchor: "center")
})
