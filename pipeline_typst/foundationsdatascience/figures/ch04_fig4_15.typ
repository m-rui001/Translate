// 图 4.15：桥式电阻网络（各边电阻标为 R=1 或 R=2）
#set page(width: 14cm, height: 6.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 828.0
#let PH = 385.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#let resistor(x0, y0, x1, y1, lab) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.1pt, fill: white)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: 11pt)[$#lab$])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 外框导线（菱形/桥式）
  draw.line(P(55, 65), P(405, 65), P(755, 65), stroke: 1.1pt)
  draw.line(P(55, 320), P(405, 320), P(755, 320), stroke: 1.1pt)
  draw.line(P(55, 65), P(55, 320), stroke: 1.1pt)
  draw.line(P(755, 65), P(755, 320), stroke: 1.1pt)
  draw.line(P(405, 65), P(405, 320), stroke: 1.1pt)

  // 五个电阻框
  resistor(175, 30, 305, 102, "R=1")
  resistor(525, 30, 655, 102, "R=2")
  resistor(175, 285, 305, 357, "R=2")
  resistor(525, 285, 655, 357, "R=1")
  resistor(375, 135, 435, 255, "")
  draw.content(P(490, 195), anchor: "center", text(size: 11pt)[$R=1$])

  // 节点与标签
  for (x, y, lab, lx, ly) in (
    (55, 192, "a", 22, 192),
    (755, 192, "b", 790, 192),
    (405, 65, "c", 405, 22),
    (405, 320, "d", 405, 368),
  ) {
    draw.circle(P(x, y), radius: 9 * u, fill: white, stroke: 1.1pt)
    draw.content(P(lx, ly), anchor: "center", text(size: 15pt)[#lab])
  }
})
