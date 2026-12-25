// ============================================================
// 图 35-6：合并后的包围球、接触点与法向（849×416 像素）
// 上排蓝球 B1,B2，下排黄球 B3,B4，之间为绿色 blobby 融合区；
// 虚线大圆为 N1/N2 包围球；黑线为 r–n 方向，标注 N1、N2。
// ============================================================
#set page(width: 849pt, height: 416pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(180, 215, 235)
#let yellow = rgb(245, 225, 130)
#let green = rgb(190, 220, 130)
#let dgray = rgb(120, 120, 120)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 416), fill: white, stroke: none)
  // 外框 N1 / N2
  draw.rect(P(60, 30), P(350, 230), fill: none, stroke: 0.8pt + dgray)
  draw.content(P(350, 214), anchor: "east", text(size: 12pt, style: "italic")[$N_1$])
  draw.rect(P(150, 220), P(470, 400), fill: none, stroke: 0.8pt + dgray)
  draw.content(P(146, 232), anchor: "east", text(size: 12pt, style: "italic")[$N_2$])
  // 绿色融合区域
  draw.line(..(P(160, 190), P(300, 160), P(430, 190), P(450, 300), P(340, 350), P(180, 300)), close: true, fill: green.transparentize(30%), stroke: none)
  // 虚线大圆
  draw.circle(P(150, 130), radius: 62, fill: none, stroke: (paint: dgray, thickness: 1.2pt, dash: "dashed"))
  draw.circle(P(270, 130), radius: 62, fill: none, stroke: (paint: dgray, thickness: 1.2pt, dash: "dashed"))
  draw.circle(P(210, 310), radius: 70, fill: none, stroke: (paint: dgray, thickness: 1.2pt, dash: "dashed"))
  draw.circle(P(370, 310), radius: 66, fill: none, stroke: (paint: dgray, thickness: 1.2pt, dash: "dashed"))
  // 4 个 blobby
  for (cx, cy, col, lab) in ((150, 130, blue, $B_1$), (270, 130, blue, $B_2$), (210, 310, yellow, $B_3$), (370, 310, yellow, $B_4$)) {
    draw.circle(P(cx, cy), radius: 44, fill: col, stroke: 1.4pt + rgb(70, 70, 70))
    draw.circle(P(cx, cy), radius: 18, fill: rgb(250, 240, 170), stroke: none)
    draw.content(P(cx, cy), anchor: "center", text(size: 13pt, style: "italic")[#lab])
  }
  // r-n 线
  draw.circle(P(78, 258), radius: 3, fill: black, stroke: none)
  draw.circle(P(140, 266), radius: 3, fill: black, stroke: none)
  draw.line(P(60, 258), P(430, 272), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.content(P(58, 246), anchor: "east", text(size: 12pt, style: "italic")[$r$])
  draw.content(P(146, 254), anchor: "west", text(size: 12pt, style: "italic")[$n$])

  draw.line(P(14, 398), P(836, 398), stroke: 4pt + rgb(0, 71, 49))
})
