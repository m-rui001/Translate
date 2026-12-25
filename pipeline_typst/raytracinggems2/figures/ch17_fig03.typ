// ============================================================
// 图 17-3：单根常量块中的多个根描述符映射到描述符堆
// Root CBV → Constants（含 5 个 uint*MapIdx 字段）→ Descriptor 17/19/21/22/24
// 坐标沿用原图 849×450 像素。
// ============================================================
#set page(width: 849pt, height: 450pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let panel = rgb(232, 240, 214)
#let blue = rgb(70, 165, 225)
#let orange = rgb(245, 155, 40)
#let green = rgb(155, 190, 20)
#let purple = rgb(140, 105, 195)
#let lgreen = rgb(196, 214, 126)
#let lgrayb = rgb(212, 212, 212)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 450), fill: white, stroke: none)

  // Root Signature 面板
  draw.rect(P(30, 34), P(200, 196), fill: panel, stroke: none)
  draw.content(P(115, 56), anchor: "center", text(size: 15pt, weight: "bold")[根签名])
  draw.rect(P(50, 86), P(180, 164), fill: lgreen, stroke: none)
  draw.content(P(115, 125), anchor: "center", text(size: 14pt)[根 CBV])

  // Constants 立方体与字段
  draw.rect(P(264, 86), P(440, 232), fill: rgb(175, 200, 65), stroke: 0.8pt + rgb(110, 130, 30))
  // 顶面/侧面做成立方体感
  draw.line(..(P(232, 96), P(264, 72), P(440, 72), P(408, 96)), fill: rgb(196, 214, 126), stroke: 0.8pt + rgb(110, 130, 30))
  draw.line(..(P(408, 96), P(440, 72), P(440, 208), P(408, 232)), fill: rgb(150, 180, 45), stroke: 0.8pt + rgb(110, 130, 30))
  draw.content(P(352, 224), anchor: "center", text(size: 14pt, weight: "bold")[常量])
  let fields = (
    ("uint ColorMapIdx;", blue, 104),
    ("uint NormalMapIdx;", orange, 126),
    ("uint MetallicMapIdx;", blue, 148),
    ("uint EmissiveMapIdx;", blue, 170),
    ("uint LightBufferIdx;", purple, 192),
  )
  for (txt, fill, y) in fields {
    draw.rect(P(246, y), P(410, y + 20), fill: fill, stroke: 0.5pt + white)
    draw.content(P(252, y + 10), anchor: "west", text(size: 11.5pt)[#txt])
  }

  // Descriptor Heap 面板
  draw.rect(P(510, 34), P(726, 412), fill: panel, stroke: none)
  draw.content(P(618, 56), anchor: "center", text(size: 16pt, weight: "bold")[描述符堆])
  let stack = (
    (78, lgrayb), (84, lgrayb), (90, lgrayb), (96, lgrayb), (102, lgrayb),
    (108, purple), (114, lgrayb), (120, blue), (126, lgrayb), (132, lgrayb),
    (138, blue), (144, lgrayb), (150, blue), (156, lgrayb), (162, orange),
    (168, lgrayb), (174, lgrayb), (180, lgrayb), (186, lgrayb),
  )
  for (y, fill) in stack {
    draw.rect(P(548, y), P(650, y + 22), fill: fill, stroke: 0.6pt + white)
  }
  draw.content(P(558, 119), anchor: "west", text(size: 10.5pt)[描述符 17])
  draw.content(P(558, 131), anchor: "west", text(size: 10.5pt)[描述符 19])
  draw.content(P(558, 149), anchor: "west", text(size: 10.5pt)[描述符 21])
  draw.content(P(558, 161), anchor: "west", text(size: 10.5pt)[描述符 22])
  draw.content(P(558, 179), anchor: "west", text(size: 10.5pt)[描述符 24])

  // 箭头：Root CBV → Constants
  draw.line(P(180, 125), P(232, 110), stroke: 1.8pt + green, mark: (end: "stealth", scale: 0.6, fill: green))
  // 字段 → 描述符箭头（颜色对应）
  let targets = ((blue, 114, 131), (orange, 136, 165), (blue, 158, 119), (blue, 180, 149), (purple, 202, 110))
  for (col, y0, y1) in targets {
    draw.line(P(410, y0), P(548, y1), stroke: 1.8pt + col, mark: (end: "stealth", scale: 0.6, fill: col))
  }

  draw.line(P(14, 436), P(836, 436), stroke: 4pt + rgb(0, 71, 49))
})
