// 原图 fig5-5.png：Excel 中设置数据透视表（字段面板与拖放区域）
#set page(width: 15cm, height: 15 * 468 / 859 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 859
#let H = 468
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 列标题 A–H
  let cw = 490 / 8
  for (i, c) in ("一个", "B", "C", "D", "E", "F", "G", "H").enumerate() {
    let x = 8 + i * cw
    draw.rect(P(x, 0), P(x + cw, 18), fill: rgb("#e8e8e8"), stroke: 0.4pt + luma(190))
    draw.content(P(x + cw / 2, 9), text(size: 5.8pt, fill: luma(50), c), anchor: "center")
  }
  // 行号
  for r in range(0, 27) {
    let y = 18 + r * 16
    draw.rect(P(0, y), P(8, y + 16), fill: rgb("#e8e8e8"), stroke: 0.3pt + luma(200))
    draw.content(P(4, y + 8), text(size: 4.8pt, fill: luma(70), str(r + 1)), anchor: "center")
  }
  // 网格
  for r in range(0, 27) { draw.line(P(8, 18 + r * 16), P(498, 18 + r * 16), stroke: 0.25pt + luma(215)) }
  for i in range(0, 9) { draw.line(P(8 + i * cw, 18), P(8 + i * cw, 444), stroke: 0.25pt + luma(215)) }
  // 透视表拖放区
  draw.rect(P(12, 18), P(498, 38), stroke: 1pt + rgb("#3b6fc4"))
  draw.content(P(255, 28), text(size: 7pt, fill: luma(120), "在此放置报表筛选字段"), anchor: "center")
  draw.rect(P(12, 55), P(476, 75), stroke: 1pt + rgb("#3b6fc4"))
  draw.content(P(244, 65), text(size: 7pt, fill: luma(120), "在此放置列字段"), anchor: "center")
  draw.rect(P(12, 90), P(65, 328), stroke: 1pt + rgb("#3b6fc4"))
  draw.content(P(38, 209), text(size: 7pt, fill: luma(120), rotate(-90deg, reflow: true)[在此放置行字段]), anchor: "center")
  draw.rect(P(76, 90), P(476, 328), stroke: 1pt + rgb("#3b6fc4"))
  draw.content(P(276, 209), text(size: 14pt, fill: luma(130), "在此放置值字段"), anchor: "center")

  // 右侧数据透视表字段面板
  draw.rect(P(518, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: 0.5pt + luma(180))
  draw.content(P(528, 16), text(size: 7.4pt, weight: "bold", fill: luma(35), "数据透视表字段"), anchor: "west")
  draw.content(P(528, 44), text(size: 5.4pt, fill: luma(90), "字段名称"), anchor: "west")
  draw.rect(P(650, 34), P(840, 52), fill: white, stroke: 0.5pt + luma(190))
  draw.content(P(660, 43), text(size: 5.4pt, fill: luma(130), "搜索字段"), anchor: "west")
  let fields = ("地区", "国家", "D1", "D2", "D3")
  for (i, f) in fields.enumerate() {
    draw.rect(P(528, 66 + i * 14), P(538, 76 + i * 14), fill: white, stroke: 0.5pt + luma(150))
    draw.content(P(546, 71 + i * 14), text(size: 5.6pt, fill: luma(35), f), anchor: "west")
  }
  draw.line(P(518, 140), P(W, 140), stroke: 0.6pt + luma(190))
  // 四个区域
  draw.line(P(688, 140), P(688, 450), stroke: 0.6pt + luma(190))
  draw.line(P(518, 296), P(W, 296), stroke: 0.6pt + luma(190))
  let quads = (("筛选", 526, 152), ("列", 696, 152), ("行", 526, 308), ("值", 696, 308))
  for (t, x, y) in quads {
    draw.rect(P(x, y), P(x + 12, y + 12), fill: luma(190), stroke: none)
    draw.content(P(x + 18, y + 6), text(size: 6pt, fill: luma(50), t), anchor: "west")
  }
  draw.content(P(620, 452), text(size: 5.4pt, fill: luma(130), "在区域之间拖动字段"), anchor: "center")

  // 底部工作表标签
  draw.rect(P(0, 444), P(498, H), fill: rgb("#f0f0f0"), stroke: none)
  let tabs = ("工作表 1", "GEcon40", "定义", "+")
  for (i, t) in tabs.enumerate() {
    let x = 12 + i * 70
    draw.rect(P(x, 448), P(x + 66, 464), fill: white, stroke: 0.4pt + luma(180))
    draw.content(P(x + 33, 456), text(size: 5.6pt, fill: luma(40), t), anchor: "center")
  }
})
