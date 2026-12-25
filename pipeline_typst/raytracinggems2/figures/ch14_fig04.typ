// ============================================================
// 图 14-4：材质/实例 ID 到缓冲区表项的编码实例化数据访问
// 上方表：Vertex / Index / Material Buffers；下方 Instance ID 拆分为
// Material Index（10 LSB，深绿）与 Geometry Index（14 MSB，橄榄绿）。
// 坐标沿用原图 849×423 像素。
// ============================================================
#set page(width: 849pt, height: 423pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(230, 230, 230)
#let olive = rgb(160, 196, 40)
#let dgreen = rgb(0, 96, 66)
#let darkgray = rgb(130, 130, 130)

#let cell(x0, y0, w, h, fill, label, txtcol: black, dashx: false) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: fill, stroke: 1pt + white)
  draw.content(P(x0 + w / 2, y0 + h / 2), anchor: "center", text(size: 15pt, fill: txtcol)[#label])
  if dashx {
    draw.line(P(x0, y0), P(x0 + w, y0 + h), stroke: 1.2pt + white)
    draw.line(P(x0 + w, y0), P(x0, y0 + h), stroke: 1.2pt + white)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 423), fill: white, stroke: none)

  // 左侧行标签
  draw.content(P(28, 82), anchor: "west", text(size: 15pt, weight: "bold")[顶点缓冲区])
  draw.content(P(28, 150), anchor: "west", text(size: 15pt, weight: "bold")[索引缓冲区])
  draw.content(P(28, 220), anchor: "west", text(size: 15pt, weight: "bold")[材质缓冲区])

  // 第一行 Vertex Buffers
  cell(190, 56, 96, 44, gray, "VB 0")
  cell(292, 56, 96, 44, gray, "VB 1")
  cell(394, 56, 96, 44, olive, "VB 2")
  cell(496, 56, 96, 44, gray, "…")
  // 第二行 Index Buffers
  cell(190, 116, 96, 44, gray, "IB 0")
  cell(292, 116, 96, 44, gray, "IB 1")
  cell(394, 116, 96, 44, olive, "IB 2")
  cell(496, 116, 96, 44, gray, "…")
  // 第三行 Material Buffers
  cell(190, 178, 96, 44, gray, "Mat 0")
  cell(292, 178, 96, 44, dgreen, "Mat 1", txtcol: white)
  cell(394, 178, 96, 44, gray, "Mat 2")
  cell(496, 178, 96, 44, gray, "", dashx: true)

  // 从 VB2/IB2 的引线到右上方，以及从 Material Index 到 Mat 1
  draw.line(P(490, 78), P(700, 78), stroke: 1.4pt + black)
  draw.line(P(700, 78), P(700, 112), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
  draw.line(P(714, 156), P(714, 96), stroke: 1.4pt + black)
  draw.line(P(714, 156), P(500, 156), stroke: 1.4pt + black)

  // 下方 Instance ID 标记与拆分条
  draw.content(P(300, 262), anchor: "east", text(size: 15pt)[实例 ID])
  draw.rect(P(318, 238), P(472, 286), fill: dgreen, stroke: none)
  draw.content(P(395, 262), anchor: "center", text(size: 15pt, fill: white)[材质索引])
  draw.rect(P(472, 238), P(660, 286), fill: olive, stroke: none)
  draw.content(P(566, 262), anchor: "center", text(size: 15pt)[几何索引])

  // 括号与位数
  draw.line(P(318, 306), P(472, 306), stroke: 1.4pt + black)
  draw.line(P(318, 296), P(318, 316), stroke: 1.4pt + black)
  draw.line(P(472, 296), P(472, 316), stroke: 1.4pt + black)
  draw.content(P(395, 326), anchor: "center", text(size: 13.5pt)[10 LSB])
  draw.line(P(472, 306), P(660, 306), stroke: 1.4pt + black)
  draw.line(P(660, 296), P(660, 316), stroke: 1.4pt + black)
  draw.content(P(566, 326), anchor: "center", text(size: 13.5pt)[14 MSB])

  // 指向 Mat 1 的箭头（自 Instance ID 向上）
  draw.line(P(395, 238), P(340, 226), stroke: 1.6pt + black, mark: (end: "stealth", scale: 0.6, fill: black))

  draw.line(P(14, 404), P(836, 404), stroke: 4pt + rgb(0, 71, 49))
})
