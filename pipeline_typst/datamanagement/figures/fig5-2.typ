// 原图 fig5-2.png：G-Econ 的 Excel 文件中的不同工作表（工作表标签栏）
#set page(width: 10cm, height: 10 * 216 / 430 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6pt, fill: luma(45))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 430
#let H = 216
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: 0.6pt + luma(170))
  // 列标题 A–F
  let cw = 186 / 6
  for (i, c) in ("一个", "B", "C", "D", "E", "F").enumerate() {
    let x = 8 + i * cw
    draw.rect(P(x, 0), P(x + cw, 16), fill: rgb("#e8e8e8"), stroke: 0.4pt + luma(190))
    draw.content(P(x + cw / 2, 8), text(size: 5.6pt, fill: luma(50), c), anchor: "center")
  }
  // 行号 1–26
  for r in range(0, 26) {
    let y = 16 + r * 5.6
    draw.rect(P(0, y), P(8, y + 5.6), fill: rgb("#e8e8e8"), stroke: 0.3pt + luma(200))
    draw.content(P(4, y + 2.8), text(size: 4.4pt, fill: luma(70), str(r + 1)), anchor: "center")
  }
  // 网格线
  for r in range(0, 27) {
    draw.line(P(8, 16 + r * 5.6), P(194, 16 + r * 5.6), stroke: 0.25pt + luma(215))
  }
  for i in range(0, 7) {
    draw.line(P(8 + i * cw, 16), P(8 + i * cw, 162), stroke: 0.25pt + luma(215))
  }
  draw.rect(P(8, 16), P(8 + cw, 16 + 5.6 * 2), stroke: 0.8pt + luma(30))
  // 底部工作表标签
  draw.rect(P(0, 176), P(W, H), fill: rgb("#f0f0f0"), stroke: none)
  draw.rect(P(4, 180), P(52, 200), fill: white, stroke: 0.5pt + luma(170))
  draw.rect(P(54, 180), P(104, 200), fill: white, stroke: 0.5pt + luma(170))
  draw.rect(P(106, 180), P(156, 200), fill: white, stroke: 0.5pt + luma(170))
  draw.line(P(106, 200), P(156, 200), stroke: 2pt + rgb("#217346"))
  draw.content(P(28, 190), text(size: 5.8pt, fill: luma(50), "工作表 1"), anchor: "center")
  draw.content(P(79, 190), text(size: 5.8pt, weight: "bold", fill: luma(30), "GEcon40"), anchor: "center")
  draw.content(P(131, 190), text(size: 5.8pt, fill: luma(50), "定义"), anchor: "center")
  draw.content(P(165, 190), text(size: 7pt, fill: luma(60), "+"), anchor: "center")
})
