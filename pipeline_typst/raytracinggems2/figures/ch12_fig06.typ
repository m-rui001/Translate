// ============================================================
// 图 12-6：t=0 时三个物体包围盒，t=1 时膨胀后的重叠包围盒
// 红/绿/蓝三组方框与对应颜色采样点。坐标沿用原图 849×401 像素。
// ============================================================
#set page(width: 849pt, height: 401pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let red = rgb(205, 35, 55)
#let green = rgb(130, 175, 40)
#let blue = rgb(35, 90, 170)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 401), fill: white, stroke: none)

  // ---------- 左侧 t=0 ----------
  draw.content(P(110, 44), anchor: "center", text(size: 26pt)[t = 0])
  // 红框 + 3 红点
  draw.rect(P(84, 66), P(156, 142), stroke: 2pt + red, fill: none)
  for d in ((104, 90), (136, 92), (100, 122)) { draw.circle(P(d.at(0), d.at(1)), radius: 5, fill: red, stroke: none) }
  // 绿框 + 3 绿点
  draw.rect(P(196, 190), P(276, 266), stroke: 2pt + green, fill: none)
  for d in ((216, 220), (256, 202), (226, 246)) { draw.circle(P(d.at(0), d.at(1)), radius: 5, fill: green, stroke: none) }
  // 蓝框 + 3 蓝点
  draw.rect(P(94, 306), P(166, 380), stroke: 2pt + blue, fill: none)
  for d in ((116, 326), (144, 348), (112, 360)) { draw.circle(P(d.at(0), d.at(1)), radius: 5, fill: blue, stroke: none) }

  // 中间箭头
  draw.line(P(338, 180), P(392, 180), stroke: 4pt + black, mark: (end: "stealth", scale: 1.0, fill: black))

  // ---------- 右侧 t=1 ----------
  draw.content(P(540, 44), anchor: "center", text(size: 26pt)[t = 1])
  // 三个重叠的大方框
  draw.rect(P(466, 76), P(678, 258), stroke: 2pt + red, fill: none)
  draw.rect(P(434, 96), P(630, 318), stroke: 2pt + blue, fill: none)
  draw.rect(P(490, 106), P(728, 306), stroke: 2pt + green, fill: none)
  // 散点
  for d in ((492, 86), (632, 270), (540, 282), (680, 280), (505, 250)) {
    draw.circle(P(d.at(0), d.at(1)), radius: 6, fill: red, stroke: none)
  }
  for d in ((540, 122), (592, 272), (664, 280), (666, 140), (510, 300)) {
    draw.circle(P(d.at(0), d.at(1)), radius: 6, fill: green, stroke: none)
  }
  for d in ((616, 108), (530, 196), (450, 320), (560, 170), (458, 128)) {
    draw.circle(P(d.at(0), d.at(1)), radius: 6, fill: blue, stroke: none)
  }

  draw.line(P(14, 382), P(836, 382), stroke: 4pt + rgb(0, 71, 49))
})
