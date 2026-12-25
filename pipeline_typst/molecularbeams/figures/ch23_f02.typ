// 图 23.2：沃尔特·埃尔萨瑟（Walter Elsasser）提出物质波实验证据的历史介绍（含三幅人物肖像）
// 原图 1459×1064 px；文字为原图英文，肖像为灰阶矢量示意近似。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1459
#let H = 1064
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let g1 = rgb("#d8d8d8")
#let g2 = rgb("#b4b4b4")
#let g3 = rgb("#8c8c8c")
#let g4 = rgb("#5e5e5e")
#let g5 = rgb("#2e2e2e")

// 通用肖像框：背景 + 头部 + 肩部（不同人物通过参数微调）
// 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
#let ell(c, rx, ry, fill: none, stroke: none) = {
  let pts = ()
  for k in range(0, 49) {
    let t = 2 * calc.pi * k / 48
    pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#let portrait(x0, y0, w, h, skin: g2, hair: g5, tie: true, glasses: false, smile: false) = {
  // 外框与阴影
  draw.rect(P(x0 + 6, y0 + 6), P(x0 + w + 6, y0 + h + 6), fill: rgb("#e6e6e6"), stroke: none)
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: g1, stroke: 2.0pt + rgb("#444444"))
  // 背景暗角
  ell(P(x0 + w / 2, y0 + h * 0.45), w * 0.42 * u, h * 0.42 * u, fill: g2, stroke: none)
  // 肩部/西装
  ell(P(x0 + w / 2, y0 + h * 0.78), w * 0.45 * u, h * 0.22 * u, fill: g4, stroke: none)
  // 衬衣领
  draw.line(P(x0 + w * 0.42, y0 + h * 0.7), P(x0 + w * 0.5, y0 + h * 0.98), stroke: 14pt + g1)
  if tie {
    draw.line(P(x0 + w * 0.5, y0 + h * 0.74), P(x0 + w * 0.5, y0 + h * 0.98), stroke: 7pt + g5)
  }
  // 颈部
  draw.rect(P(x0 + w * 0.40, y0 + h * 0.56), P(x0 + w * 0.60, y0 + h * 0.76), fill: g3, stroke: none)
  // 头部
  ell(P(x0 + w * 0.5, y0 + h * 0.42), w * 0.22 * u, h * 0.25 * u, fill: skin, stroke: none)
  // 头发
  ell(P(x0 + w * 0.5, y0 + h * 0.24), w * 0.24 * u, h * 0.12 * u, fill: hair, stroke: none)
  ell(P(x0 + w * 0.29, y0 + h * 0.32), w * 0.08 * u, h * 0.1 * u, fill: hair, stroke: none)
  ell(P(x0 + w * 0.71, y0 + h * 0.32), w * 0.08 * u, h * 0.1 * u, fill: hair, stroke: none)
  // 眉眼
  draw.line(P(x0 + w * 0.36, y0 + h * 0.36), P(x0 + w * 0.45, y0 + h * 0.35), stroke: 2pt + g5)
  draw.line(P(x0 + w * 0.55, y0 + h * 0.35), P(x0 + w * 0.64, y0 + h * 0.36), stroke: 2pt + g5)
  ell(P(x0 + w * 0.41, y0 + h * 0.40), w * 0.025 * u, h * 0.012 * u, fill: g5, stroke: none)
  ell(P(x0 + w * 0.59, y0 + h * 0.40), w * 0.025 * u, h * 0.012 * u, fill: g5, stroke: none)
  if glasses {
    draw.circle(P(x0 + w * 0.41, y0 + h * 0.40), radius: w * 0.055 * u, stroke: 1.0pt + g4, fill: none)
    draw.circle(P(x0 + w * 0.59, y0 + h * 0.40), radius: w * 0.055 * u, stroke: 1.0pt + g4, fill: none)
    draw.line(P(x0 + w * 0.47, y0 + h * 0.40), P(x0 + w * 0.53, y0 + h * 0.40), stroke: 1.0pt + g4)
  }
  // 鼻子与嘴
  draw.line(P(x0 + w * 0.5, y0 + h * 0.42), P(x0 + w * 0.49, y0 + h * 0.51), stroke: 1.8pt + g4)
  if smile {
    draw.line(P(x0 + w * 0.44, y0 + h * 0.55), P(x0 + w * 0.56, y0 + h * 0.55), stroke: 2.2pt + g5)
    draw.line(P(x0 + w * 0.45, y0 + h * 0.56), P(x0 + w * 0.47, y0 + h * 0.575), stroke: 1.6pt + g4)
    draw.line(P(x0 + w * 0.55, y0 + h * 0.56), P(x0 + w * 0.53, y0 + h * 0.575), stroke: 1.6pt + g4)
  } else {
    draw.line(P(x0 + w * 0.45, y0 + h * 0.55), P(x0 + w * 0.55, y0 + h * 0.55), stroke: 2.2pt + g5)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 三幅肖像 ============
  // W. Elsasser（左上）
  portrait(44, 18, 260, 300, skin: g2, hair: g4, tie: true, smile: true)
  draw.content(P(120, 348), text(size: 10pt, font: "Arial")[W. Elsasser])
  draw.content(P(112, 378), text(size: 10pt, font: "Arial")[1904-1942])

  // F. Hund（右上）
  portrait(1118, 188, 294, 344, skin: g2, hair: g3, tie: true, glasses: true, smile: false)
  draw.content(P(1232, 560), text(size: 10pt, font: "Arial")[F. Hund])
  draw.content(P(1214, 592), text(size: 10pt, font: "Arial")[1896-1997])

  // J. Franck（左下）
  portrait(30, 612, 286, 330, skin: g2, hair: g4, tie: true, smile: false)
  // 小胡子
  draw.line(P(120, 800), P(204, 796), stroke: 10pt + g5)
  draw.content(P(102, 968), text(size: 10pt, font: "Arial")[J. Franck])
  draw.content(P(94, 1000), text(size: 10pt, font: "Arial")[1882-1964])

  // ============ 英文正文 ============
  let tx = 330
  let fs = 10.5pt
  // 第一段（红色 1925 开头）
  draw.content(P(tx, 84), anchor: "north-west", text(size: 10.5pt, font: "Arial", fill: rgb("#c0392b"), weight: "bold")[1925])
  draw.content(P(tx + 86, 84), anchor: "north-west", text(size: 10.5pt, font: "Arial")[Walter Elsasser, a student in Born’s Seminar])
  draw.content(P(tx, 130), anchor: "north-west", text(size: 10.5pt, font: "Arial")[„Die Struktur der Materie“ heard])
  draw.content(P(tx + 26, 176), anchor: "north-west", text(size: 10.5pt, font: "Arial")[a talk by Frederick Hund about])
  draw.content(P(tx, 222), anchor: "north-west", text(size: 10.5pt, font: "Arial")[the experiments of Davisson and])
  draw.content(P(tx, 268), anchor: "north-west", text(size: 10.5pt, font: "Arial")[Kunsman])

  // 第二段
  let y2 = 440
  let lines2 = (
    "Walter came up with the idea that this could be",
    "evidence for de Broglie’s idea of matter waves.",
    "    James Franck suggested to Walter",
    "that he should  submit an article to",
    "the journal",
    "The short note appeared on July 18,1925.",
    "Thus Elsasser was the first to point to",
    "experiments confirming de Broglie’s ideas",
  )
  for (i, line) in lines2.enumerate() {
    draw.content(P(if i == 2 { tx + 30 } else { tx }, y2 + i * 46), anchor: "north-west", text(size: 10.5pt, font: "Arial")[#line])
  }
  // 期刊名斜体（覆盖在第 5 行上，原图为斜体）
  draw.content(P(tx + 148, y2 + 4 * 46), anchor: "north-west", text(size: 10.5pt, font: "Arial", style: "italic")[Die Naturwissenschaften.])
})
