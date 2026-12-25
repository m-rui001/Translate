// 原图 fig4-1.png：二进制文件内容的十六进制/文本对照视图
#set page(width: 14cm, height: 14 * 144 / 860 * 1cm, margin: 0pt)
#set text(font: ("Consolas", "Noto Sans SC"), size: 6.4pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 860
#let H = 144
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(0, 0), P(W, 24), fill: rgb("#e9e9e9"), stroke: none)
  draw.content(P(10, 12), text(size: 7pt, weight: "bold", fill: luma(30), "偏移量"), anchor: "west")
  draw.content(P(90, 12), text(size: 7pt, weight: "bold", fill: luma(30), "十六进制字节"), anchor: "west")
  draw.content(P(560, 12), text(size: 7pt, weight: "bold", fill: luma(30), "文本"), anchor: "west")
  let rows = (
    ("00000000", "54 68 69 73 20 69 73 20 61 20 74 65 78 74 20 66", "这是一个文本文件"),
    ("00000010", "69 6c 65 2e 0一个 54 68 69 73 20 69 73 20 6c 69 6e", "ile.·这是 lin"),
    ("00000020", "65 20 32 2e 0一个", "e 2.·"),
  )
  for (i, r) in rows.enumerate() {
    let y = 38 + i * 22
    draw.content(P(10, y), text(size: 6.6pt, fill: luma(60), r.at(0)), anchor: "west")
    draw.content(P(90, y), text(size: 6.6pt, fill: luma(20), r.at(1)), anchor: "west")
    draw.content(P(560, y), text(size: 6.6pt, fill: luma(20), r.at(2)), anchor: "west")
  }
  draw.rect(P(0, 0), P(W, H), stroke: 0.6pt + luma(190))
})
