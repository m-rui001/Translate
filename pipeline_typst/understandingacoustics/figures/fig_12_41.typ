// 图 12.41 三种活塞安装/振动形式：(a) 双面活塞、(b) 单面加障板、(c) 闭管端活塞
#set page(width: 14cm, height: 5.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 457
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let red = rgb("#c02a2a")

// 黑色粗条
#let bar(x0, y0, x1, y1, s: 16pt) = draw.line(P(x0, y0), P(x1, y1), stroke: s + ink)
// 细箭头
#let arrow(a, b, col: ink) = draw.line(a, b, stroke: 1.6pt + col, mark: (end: "stealth", fill: col, scale: 0.85))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== a) =====
  bar(120, 28, 255, 28)
  bar(150, 55, 150, 280)
  bar(225, 55, 225, 280)
  bar(120, 310, 255, 310)
  arrow(P(115, 210), P(35, 210))
  arrow(P(262, 210), P(340, 210))
  draw.content(P(172, 380), anchor: "center", text(size: 12pt)[a)])
  // ===== b) =====
  bar(490, 25, 600, 25)
  bar(545, 55, 545, 300)
  bar(490, 330, 600, 330)
  arrow(P(450, 200), P(530, 200), col: red)
  arrow(P(558, 200), P(640, 200))
  draw.content(P(545, 390), anchor: "center", text(size: 12pt)[b)])
  // ===== c) =====
  bar(860, 25, 1055, 25)
  bar(860, 25, 860, 350)
  bar(860, 350, 1055, 350)
  bar(980, 55, 980, 320)
  arrow(P(1000, 220), P(1068, 220))
  arrow(P(1092, 220), P(1110, 220))
  // 虚线短横（自由辐射示意）
  draw.line(P(1020, 220), P(1088, 220), stroke: 1.2pt + ink, dash: "dashed")
  draw.content(P(945, 415), anchor: "center", text(size: 12pt)[c)])
})
