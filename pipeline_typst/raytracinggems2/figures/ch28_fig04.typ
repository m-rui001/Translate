// ============================================================
// 图 28-4：(a) n = 1 时光线原点的平移；(b) n = 1.5 时光线透过玻璃
// 的两次折射原点修正（Ray TMin = -t_i n）。849×484 像素。
// ============================================================
#set page(width: 849pt, height: 484pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let glass = rgb(175, 215, 240)
#let dgray = (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed")

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 484), fill: white, stroke: none)

  // ---------- (a) n = 1 ----------
  draw.content(P(20, 36), anchor: "west", text(size: 14pt, style: "italic")[首次折射起点])
  draw.content(P(36, 60), anchor: "west", text(size: 12pt)[(Ray TMin = $-t_i n$)])
  // 蓝色竖条（Billboard Plane）
  draw.rect(P(82, 112), P(118, 244), fill: glass, stroke: 1pt + rgb(60, 110, 150))
  draw.content(P(150, 112), anchor: "west", text(size: 11pt)[公告板平面])
  // 斜线光线
  draw.line(P(38, 268), P(140, 130), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(92, 250), P(150, 190), stroke: 1.4pt + rgb(220, 160, 60), mark: (end: "stealth", scale: 0.6, fill: rgb(220, 160, 60)))
  draw.content(P(40, 286), anchor: "west", text(size: 12pt)[原点])
  draw.content(P(160, 200), anchor: "west", text(size: 12pt)[新光线起点])
  // 光轴虚线
  draw.line(P(30, 310), P(250, 310), stroke: dgray)
  draw.content(P(112, 340), anchor: "center", text(size: 13pt)[(a) $n = 1$])

  // ---------- (b) n = 1.5 ----------
  draw.content(P(300, 36), anchor: "west", text(size: 14pt, style: "italic")[首次折射起点])
  draw.content(P(306, 60), anchor: "west", text(size: 12pt)[(Ray TMin = $-t_i n$)])
  draw.content(P(680, 36), anchor: "west", text(size: 14pt, style: "italic")[二次折射起点])
  draw.content(P(690, 60), anchor: "west", text(size: 12pt)[(Ray TMin = $-t'_i t_i n$)])
  // 两个玻璃长方体
  draw.rect(P(400, 196), P(458, 356), fill: glass.transparentize(40%), stroke: 1.6pt + rgb(70, 150, 220))
  draw.rect(P(392, 260), P(466, 350), fill: rgb(200, 230, 245).transparentize(30%), stroke: 1.4pt + rgb(70, 150, 220))
  draw.rect(P(686, 150), P(796, 292), fill: rgb(235, 248, 252).transparentize(20%), stroke: 1.6pt + rgb(70, 150, 220))
  draw.content(P(740, 136), anchor: "center", text(size: 12pt)[玻璃])
  // 入射与折射光线
  draw.line(P(286, 334), P(402, 210), stroke: 1.4pt + black)
  draw.line(P(402, 210), P(448, 286), stroke: 1.4pt + rgb(220, 90, 60))
  draw.line(P(448, 286), P(700, 236), stroke: 1.4pt + rgb(220, 90, 60))
  draw.line(P(700, 236), P(760, 220), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.5, fill: black))
  // 交点与虚线
  for x in (402, 448, 700, 760) {
    draw.line(P(x, 150), P(x, 400), stroke: dgray)
  }
  draw.line(P(286, 334), P(760, 334), stroke: dgray)
  // 标注
  draw.content(P(392, 244), anchor: "east", text(size: 12pt, style: "italic")[$t_i n$])
  draw.content(P(404, 300), anchor: "west", text(size: 12pt, style: "italic")[$t_1$])
  draw.content(P(452, 282), anchor: "west", text(size: 12pt, style: "italic")[$t_2$])
  draw.content(P(696, 250), anchor: "east", text(size: 12pt, style: "italic")[$t_3$])
  draw.content(P(306, 296), anchor: "west", text(size: 12pt, style: "italic")[$t_i n$])
  draw.content(P(360, 334), anchor: "center", text(size: 12pt, style: "italic")[$t_i n$])
  draw.content(P(404, 378), anchor: "west", text(size: 12pt, style: "italic")[$h_1$])
  draw.content(P(466, 352), anchor: "west", text(size: 12pt, style: "italic")[$h_2$])
  draw.content(P(430, 466), anchor: "center", text(size: 13pt)[（b）$n = 1.5$（折射率）])

  draw.line(P(14, 462), P(836, 462), stroke: 4pt + rgb(0, 71, 49))
})
