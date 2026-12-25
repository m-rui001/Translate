// ============================================================
// 图 35-10：四个 blobby 的包围框与接触法向（849×417 像素）
// 上排 B1、B2（蓝），下排 B3、B4（黄），绿色为融合区；
// 方框 N1/N2；黑线 r–n 与接触点。
// ============================================================
#set page(width: 849pt, height: 417pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(180, 215, 235)
#let yellow = rgb(245, 225, 130)
#let green = rgb(190, 220, 130)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 417), fill: white, stroke: none)
  // 框 N1、N2
  draw.rect(P(90, 30), P(540, 226), fill: none, stroke: 1.2pt + rgb(90, 140, 200))
  draw.content(P(540, 210), anchor: "east", text(size: 12pt, style: "italic")[$N_1$])
  draw.rect(P(140, 246), P(630, 410), fill: none, stroke: 1.2pt + rgb(220, 180, 60))
  draw.content(P(134, 258), anchor: "east", text(size: 12pt, style: "italic")[$N_2$])
  // 绿色融合区
  draw.line(..(P(230, 190), P(400, 170), P(530, 200), P(560, 300), P(420, 340), P(250, 300)), close: true, fill: green.transparentize(30%), stroke: none)
  // 四个 blobby
  for (cx, cy, r, col, lab) in (
    (220, 130, 62, blue, $B_1$), (400, 130, 62, blue, $B_2$),
    (300, 320, 72, yellow, $B_3$), (490, 320, 72, yellow, $B_4$),
  ) {
    draw.circle(P(cx, cy), radius: r, fill: col, stroke: 1.4pt + rgb(70, 70, 70))
    draw.circle(P(cx, cy), radius: r * 0.4, fill: rgb(250, 240, 170), stroke: none)
    draw.content(P(cx, cy), anchor: "center", text(size: 14pt, style: "italic")[#lab])
  }
  // 法向 r-n
  draw.circle(P(110, 252), radius: 3, fill: black, stroke: none)
  draw.circle(P(236, 260), radius: 3, fill: black, stroke: none)
  draw.line(P(96, 252), P(640, 278), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(94, 240), anchor: "east", text(size: 12pt, style: "italic")[$r$])
  draw.content(P(240, 246), anchor: "west", text(size: 12pt, style: "italic")[$n$])

  draw.line(P(14, 398), P(836, 398), stroke: 4pt + rgb(0, 71, 49))
})
