// 图 14.1　三篇论文使用不同数据集（DOI 10.12757/BBk.MiDi.9921.11.10）
// 三张论文卡片（Paper 1/2/3）下方粗箭头指向 DOI 条目，说明同一 DOI 对应不同数据来源的研究。
#set page(width: 15cm, height: 15cm * 724 / 1206, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1206
#let H = 724
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 论文卡片（带右上角折角）
#let paper(x1, y1, x2, y2, title, quote) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#e9e9e9"), stroke: 2.0pt + luma(20))
  // 折角：深色三角
  draw.line(P(x2 - 55, y1), P(x2, y1), P(x2, y1 + 55), close: true, fill: luma(40), stroke: none)
  draw.line(P(x2 - 55, y1), P(x2, y1 + 55), stroke: 2.0pt + luma(20))
  // 放大镜图标
  draw.circle(P(x2 - 85, y1 + 90), radius: 16 * u, fill: none, stroke: 2.0pt + luma(20))
  draw.line(P(x2 - 73, y1 + 102), P(x2 - 55, y1 + 120), stroke: 3.0pt + luma(20))
  draw.content(P(x1 + 22, y1 + 26), anchor: "west", text(size: 13pt, weight: "bold", fill: luma(15), title))
  draw.content(P(x1 + 22, (y1 + y2) / 2 + 10), anchor: "west", block(width: (x2 - x1 - 42) * 0.9 * u * 1cm)[
    #set par(justify: false, leading: 0.55em)
    #text(size: 11pt, style: "italic", fill: luma(20), quote)
  ])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  paper(12, 12, 282, 342, [Paper 1], […Based on the MiDi data of the Deutsche Bundesbank…¹])
  paper(328, 12, 600, 342, [Paper 2], […research dataset “Microdatabase Direct Investment”…²])
  paper(648, 12, 920, 342, [Paper 3], […newly available firm-level data set from the Deutsche Bundesbank…³])

  // 粗向下箭头
  draw.line(P(95, 375), P(750, 375), P(750, 402), P(835, 402), P(470, 520), P(105, 402), P(95, 402), close: true, fill: luma(35), stroke: none)

  // DOI 圆角条目
  draw.rect(P(145, 430), P(910, 505), fill: rgb("#e9e9e9"), stroke: 2.2pt + luma(20), radius: 14pt)
  // 数据库圆柱图标
  draw.rect(P(165, 445), P(205, 492), fill: luma(25), stroke: none)
  draw.circle(P(185, 445), radius: 20 * u, fill: luma(25), stroke: none)
  draw.circle(P(185, 492), radius: 20 * u, fill: luma(25), stroke: none)
  draw.rect(P(166, 445), P(204, 492), fill: luma(25), stroke: none)
  for k in range(3) {
    draw.line(P(165, 457 + k * 13), P(205, 457 + k * 13), stroke: 1.6pt + luma(120))
  }
  draw.content(P(240, 468), anchor: "west", text(size: 14pt, weight: "bold", fill: luma(15))[DOI: 10.12757/BBk.MiDi.9921.11.10])
})
