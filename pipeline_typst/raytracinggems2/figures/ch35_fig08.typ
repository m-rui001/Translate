// ============================================================
// 图 35-8：下排两个 blobby B3、B4 的接触与法向放大（849×448 像素）
// 黄色 blobby 被绿色融合区连接，虚线圆为对应包围球，箭头标注 r、n。
// ============================================================
#set page(width: 849pt, height: 448pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let yellow = rgb(245, 225, 130)
#let green = rgb(190, 220, 130)
#let gray = rgb(130, 130, 130)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 448), fill: white, stroke: none)
  // N1/N2 框
  draw.rect(P(180, 60), P(560, 380), fill: none, stroke: 1pt + rgb(80, 130, 180))
  draw.content(P(560, 350), anchor: "east", text(size: 12pt, style: "italic")[$N_1$])
  draw.rect(P(250, 200), P(690, 430), fill: none, stroke: 0.9pt + rgb(200, 160, 40))
  draw.content(P(250, 416), anchor: "east", text(size: 12pt, style: "italic")[$N_2$])
  // 绿色融合区
  draw.line(..(P(330, 210), P(430, 180), P(540, 220), P(550, 330), P(450, 380), P(320, 330)), close: true, fill: green.transparentize(25%), stroke: none)
  // 虚线包围圆
  draw.circle(P(310, 190), radius: 96, fill: none, stroke: (paint: gray, thickness: 1.2pt, dash: "dashed"))
  draw.circle(P(500, 300), radius: 100, fill: none, stroke: (paint: gray, thickness: 1.2pt, dash: "dashed"))
  // 两个黄色 blobby
  draw.circle(P(310, 190), radius: 72, fill: yellow, stroke: 1.4pt + rgb(80, 80, 80))
  draw.circle(P(500, 300), radius: 76, fill: yellow, stroke: 1.4pt + rgb(80, 80, 80))
  draw.circle(P(310, 190), radius: 38, fill: rgb(250, 240, 175), stroke: none)
  draw.circle(P(500, 300), radius: 42, fill: rgb(250, 240, 175), stroke: none)
  draw.content(P(310, 190), anchor: "center", text(size: 14pt, style: "italic")[$B_3$])
  draw.content(P(500, 300), anchor: "center", text(size: 14pt, style: "italic")[$B_4$])
  // 箭头 r / n
  draw.line(P(170, 100), P(300, 160), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(172, 86), anchor: "east", text(size: 12pt, style: "italic")[$r$])
  draw.line(P(260, 350), P(330, 250), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(250, 366), anchor: "east", text(size: 12pt, style: "italic")[$n$])

  draw.line(P(14, 432), P(836, 432), stroke: 4pt + rgb(0, 71, 49))
})
