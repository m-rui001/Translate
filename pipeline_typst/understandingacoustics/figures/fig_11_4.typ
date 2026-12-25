// 图 11.4 扩张室（左）与收缩室（右）消声器：面积 A、A_c 与腔长 L
#set page(width: 14cm, height: 4.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 381
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 双向尺寸箭头
#let dim(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.3pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(x0, y - 28), P(x0, y + 12), stroke: 1.2pt + ink)
  draw.line(P(x1, y - 28), P(x1, y + 12), stroke: 1.2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：扩张室 =====
  draw.line(..(P(20, 55), P(150, 55), P(150, 16), P(390, 16), P(390, 55), P(530, 55)), stroke: 1.8pt + ink)
  draw.line(..(P(20, 250), P(128, 250), P(128, 290), P(412, 290), P(412, 250), P(530, 250)), stroke: 1.8pt + ink)
  draw.content(P(48, 155), anchor: "center", text(size: 12pt, style: "italic")[A])
  draw.content(P(270, 155), anchor: "center", text(size: 12pt, style: "italic")[$A_c$])
  draw.content(P(485, 155), anchor: "center", text(size: 12pt, style: "italic")[A])
  dim(128, 412, 342)
  draw.content(P(270, 342), anchor: "center", text(size: 12pt, style: "italic")[L])
  // ===== 右：收缩室 =====
  draw.line(..(P(620, 55), P(745, 55), P(745, 82), P(955, 82), P(955, 55), P(1090, 55)), stroke: 1.8pt + ink)
  draw.line(..(P(620, 250), P(728, 250), P(728, 222), P(940, 222), P(940, 250), P(1090, 250)), stroke: 1.8pt + ink)
  draw.content(P(650, 155), anchor: "center", text(size: 12pt, style: "italic")[A])
  draw.content(P(850, 155), anchor: "center", text(size: 12pt, style: "italic")[$A_c$])
  draw.content(P(1038, 155), anchor: "center", text(size: 12pt, style: "italic")[A])
  dim(745, 955, 342)
  draw.content(P(850, 342), anchor: "center", text(size: 12pt, style: "italic")[L])
})
