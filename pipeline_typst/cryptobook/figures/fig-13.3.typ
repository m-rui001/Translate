// 图 13.3：PKCS#1 v1.5 签名填充格式（00 01 || FF...FF || 00 || 哈希标识 || 消息哈希）
#set page(width: 11cm, height: 2.69cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.0
#let u = W / 682.0
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(682, 167), fill: white, stroke: none)
  draw.content(P(22, 88), text(size: 11pt)[$D colon$], anchor: "west")
  // 顶部 16 位尺寸
  draw.line(P(88, 38), P(88, 52), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(140, 38), P(140, 52), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(88, 45), P(140, 45), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(114, 30), text(size: 10pt)[$16$ 位])
  // 填充块
  draw.rect(P(88, 68), P(140, 105), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.rect(P(140, 68), P(515, 105), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.rect(P(515, 68), P(678, 105), stroke: (paint: black, thickness: 1.2pt), fill: white)
  draw.content(P(114, 87), text(size: 10pt)[00 01])
  draw.content(P(328, 87), text(size: 10pt)[FF FF FF ... FF FF 00 DI])
  draw.content(P(597, 87), text(size: 11pt)[$H(m)$])
  // 底部 t 位尺寸
  draw.line(P(88, 120), P(88, 134), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(672, 120), P(672, 134), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(88, 127), P(672, 127), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(380, 114), text(size: 10pt)[$t$ 位])
})
