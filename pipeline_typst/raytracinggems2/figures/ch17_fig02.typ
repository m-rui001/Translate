// ============================================================
// 图 17-2：D3D12 根签名、描述符堆与常量缓冲区关系
// Root Signature（SRV Table A/B、Root CBV）→ Descriptor Heap（17–19、23–25）
// 与 Constants 立方体。坐标沿用原图 849×460 像素。
// ============================================================
#set page(width: 849pt, height: 460pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let panel = rgb(232, 240, 214)
#let blue = rgb(70, 165, 225)
#let orange = rgb(245, 155, 40)
#let green = rgb(155, 190, 20)
#let lgreen = rgb(196, 214, 126)
#let lgrayb = rgb(212, 212, 212)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 460), fill: white, stroke: none)

  // Root Signature 面板
  draw.rect(P(40, 34), P(226, 246), fill: panel, stroke: none)
  draw.content(P(133, 56), anchor: "center", text(size: 16pt, weight: "bold")[根签名])
  draw.rect(P(60, 82), P(206, 118), fill: blue, stroke: none)
  draw.content(P(133, 100), anchor: "center", text(size: 14pt, fill: white)[SRV 表 A])
  draw.rect(P(60, 124), P(206, 160), fill: orange, stroke: none)
  draw.content(P(133, 142), anchor: "center", text(size: 14pt, fill: white)[SRV 表 B])
  draw.rect(P(60, 166), P(206, 232), fill: lgreen, stroke: none)
  draw.content(P(133, 199), anchor: "center", text(size: 14pt)[根 CBV])

  // Descriptor Heap 面板
  draw.rect(P(480, 34), P(672, 412), fill: panel, stroke: none)
  draw.content(P(576, 56), anchor: "center", text(size: 16pt, weight: "bold")[描述符堆])
  // 描述符堆（竖直堆叠的小格）
  let stack = (
    (78, lgrayb), (84, lgrayb), (90, lgrayb), (96, lgrayb), (102, lgrayb), (108, lgrayb),
    (114, blue), (120, blue), (126, blue),
    (132, lgrayb), (138, lgrayb), (144, lgrayb), (150, lgrayb), (156, lgrayb), (162, lgrayb), (168, lgrayb),
    (174, orange), (180, orange), (186, orange),
    (192, lgrayb), (198, lgrayb), (204, lgrayb), (210, lgrayb), (216, lgrayb),
  )
  for (y, fill) in stack {
    draw.rect(P(512, y), P(600, y + 20), fill: fill, stroke: 0.6pt + white)
  }
  draw.content(P(523, 118), anchor: "west", text(size: 10.5pt)[描述符 17])
  draw.content(P(523, 130), anchor: "west", text(size: 10.5pt)[描述符 18])
  draw.content(P(523, 142), anchor: "west", text(size: 10.5pt)[描述符 19])
  draw.content(P(523, 178), anchor: "west", text(size: 10.5pt)[描述符 23])
  draw.content(P(523, 190), anchor: "west", text(size: 10.5pt)[描述符 24])
  draw.content(P(523, 202), anchor: "west", text(size: 10.5pt)[描述符 25])

  // Constants 立方体（3D）
  draw.line(..(P(232, 348), P(300, 328), P(372, 348), P(304, 368)), close: true, fill: rgb(170, 196, 60), stroke: 0.8pt + rgb(110, 130, 30))
  draw.line(..(P(232, 348), P(304, 368), P(304, 432), P(232, 412)), close: true, fill: rgb(186, 208, 80), stroke: 0.8pt + rgb(110, 130, 30))
  draw.line(..(P(304, 368), P(372, 348), P(372, 412), P(304, 432)), close: true, fill: rgb(150, 180, 45), stroke: 0.8pt + rgb(110, 130, 30))
  draw.content(P(302, 398), anchor: "center", text(size: 14pt, weight: "bold")[常量])

  // 箭头：SRV Table A → Descriptor 17；SRV Table B → Descriptor 23；Root CBV → Constants
  let bluecurve = ()
  for i in range(21) {
    let t = i / 20
    let x = 206 + 306 * t
    let y = 100 + 20 * t + 90 * t * t
    bluecurve += (P(x, y),)
  }
  draw.line(..bluecurve, stroke: 1.8pt + blue, mark: (end: "stealth", scale: 0.6, fill: blue))
  let orangecurve = ()
  for i in range(21) {
    let t = i / 20
    let x = 206 + 306 * t
    let y = 142 + 20 * t + 166 * t * t
    orangecurve += (P(x, y),)
  }
  draw.line(..orangecurve, stroke: 1.8pt + orange, mark: (end: "stealth", scale: 0.6, fill: orange))
  draw.line(P(206, 199), P(255, 210), P(290, 330), stroke: 1.8pt + lgreen, mark: (end: "stealth", scale: 0.6, fill: lgreen))

  draw.line(P(14, 446), P(836, 446), stroke: 4pt + rgb(0, 71, 49))
})
