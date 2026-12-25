// 图 15.2：波包传播中的高度剖面 h(x) 与扰动宽度 dx 示意（虚线为各层高度）
#set page(width: 14cm, height: 7.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 301
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(25, 6), P(539, 238), stroke: 1.8pt + ink)
  // 水平虚线
  for y in (36, 54, 69, 90, 102) {
    draw.line(P(25, y), P(539, y), stroke: (paint: ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  }
  // 竖直虚线
  for x in (213, 245) {
    draw.line(P(x, 6), P(x, 238), stroke: (paint: ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  }
  // 高度剖面曲线
  let pts = ((28, 68), (45, 61), (70, 52), (100, 44), (135, 38), (170, 36), (200, 37), (215, 39),
    (230, 43), (245, 48), (270, 58), (300, 70), (330, 82), (365, 92), (400, 99), (435, 103),
    (465, 103), (495, 98), (525, 94), (538, 92))
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: 2.2pt + ink)
  // 左侧标注 h_o
  draw.content(P(12, 68), anchor: "center", text(size: 13pt, style: "italic", fill: ink)[$h_o$])
  // 下方 dx 标注与双向箭头
  draw.content(P(225, 282), anchor: "center", text(size: 13pt, fill: ink)[dx])
  draw.line(P(150, 263), P(183, 263), stroke: 1.2pt + ink)
  draw.line(P(183, 263), P(197, 258), stroke: 1.2pt + ink)
  draw.line(P(183, 263), P(197, 268), stroke: 1.2pt + ink)
  draw.line(P(306, 263), P(273, 263), stroke: 1.2pt + ink)
  draw.line(P(273, 263), P(259, 258), stroke: 1.2pt + ink)
  draw.line(P(273, 263), P(259, 268), stroke: 1.2pt + ink)
})
