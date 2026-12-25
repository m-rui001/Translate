// 图 12.2 时间有序新闻数据集切片（日期：关键词集合）
// 原图 1200×166；等宽字体逐行重排 5 条记录。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1200
#let H = 166
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  draw.content(P(8, 18), text(font: "Consolas", size: 10.5pt)[2013-08-14: ['新兴市场', '全球经济']], anchor: "west")
  draw.content(P(8, 51), text(font: "Consolas", size: 10.5pt)[2013-08-14: ['央行', '市场', '英国商业与经济', '…']], anchor: "west")
  draw.content(P(8, 84), text(font: "Consolas", size: 10.5pt)[2013-08-14: ['支持服务', '法国经济', '全球经济', '…']], anchor: "west")
  draw.content(P(8, 117), text(font: "Consolas", size: 10.5pt)[2013-08-14: ['央行', '美国量化宽松', '美国经济', '…']], anchor: "west")
  draw.content(P(8, 150), text(font: "Consolas", size: 10.5pt)[2013-08-14: ['央行', '欧洲紧缩', '全球经济', '…']], anchor: "west")
})
