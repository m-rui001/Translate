// 图 10.1　神经网络架构：宽模型
// 宽模型由输入层经多层全连接 + Dropout + 批归一化后输出 softmax 激活。
// 坐标沿用原图像素（左上原点，y 向下），画布宽 15cm，与原图等比例。
#set page(width: 15cm, height: 15cm * 307 / 1352, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1352
#let H = 307
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)
#let fs = 8.6pt

// 空心矩形框 + 居中多行文字
#let boxed(x1, y1, x2, y2, body, fill: white) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 0.8pt + luma(60))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, fill: luma(25), body))
}
// 灰色细箭头
#let arr(a, b) = draw.line(a, b, stroke: 0.9pt + luma(110), mark: (end: "stealth"))

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 各层方框（像素坐标取自原图）
  boxed(11, 21, 160, 94, [Input \ W-200], fill: rgb("#fcdab7"))
  boxed(370, 7, 559, 96, [Dense Layer \ Units 250 \ relu activation])
  boxed(750, 7, 939, 96, [Dense Layer \ Units 250 \ relu activation])
  boxed(179, 197, 371, 286, [Dropout Layer \ 0.5])
  boxed(559, 197, 751, 286, [Dropout Layer \ 0.3])
  boxed(905, 197, 1164, 299, [Dropout Layer \ 0.3 + \ Batch normalization])
  boxed(1108, 32, 1340, 95, [Output Layer \ activation softmax], fill: rgb("#7f86c9"))

  // 连接箭头：输入→Dropout0.5→Dense1→Dropout0.3→Dense2→Dropout0.3+BN→输出
  arr(P(160, 58), P(268, 197))
  arr(P(301, 197), P(402, 96))
  arr(P(512, 96), P(626, 197))
  arr(P(650, 197), P(785, 96))
  arr(P(860, 96), P(1018, 197))
  arr(P(1085, 270), P(1215, 95))
})
