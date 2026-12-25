// 图 9.5 变量与变量关系自查清单（两项复选）
#set page(width: 14cm, height: 2.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1135
#let H = 214
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 6), fill: white, stroke: 1.2pt + ink)
  let cb(x, y) = {
    draw.rect(P(x, y - 11), P(x + 16, y + 5), fill: white, stroke: 1.4pt + ink)
    draw.line(P(x + 3, y - 3), P(x + 7, y + 2), P(x + 14, y - 9), stroke: 1.8pt + ink)
  }
  cb(22, 48)
  draw.content(P(48, 48), anchor: "west", text(size: 10pt, fill: ink)[变量和变量类型是否已确定？如果有多个变量，是否存在感兴趣交互作用或混杂结构？])
  cb(22, 128)
  draw.content(P(48, 128), anchor: "west", text(size: 10pt, fill: ink)[变量间关系：变量的数据可能是独立的还是相关的？])
})
