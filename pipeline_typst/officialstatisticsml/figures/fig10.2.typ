// 图 10.2　神经网络架构：宽与深模型
// 上部为宽模型分支，下部为带卷积/最大池化的深模型分支，二者汇入输出层。
#set page(width: 15cm, height: 15cm * 949 / 1233, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1233
#let H = 949
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)
#let fs = 7.4pt

#let boxed(x1, y1, x2, y2, body, fill: white) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 0.8pt + luma(60))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, fill: luma(25), body))
}
#let arr(a, b) = draw.line(a, b, stroke: 1.0pt + luma(120), mark: (end: "stealth"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 上部：宽模型分支 ----
  boxed(81, 21, 230, 95, [Input \ W-200], fill: rgb("#fcdab7"))
  boxed(381, 8, 564, 107, [Dense Layer \ Units 250 \ relu activation])
  boxed(698, 8, 881, 107, [Dense Layer \ Units 250 \ relu activation])
  boxed(219, 178, 407, 246, [Dropout Layer \ 0.5])
  boxed(540, 178, 728, 246, [Dropout Layer \ 0.3])
  boxed(823, 165, 1074, 266, [Dropout Layer \ 0.3 + \ Batch normalization])

  arr(P(155, 95), P(313, 178))
  arr(P(340, 178), P(430, 107))
  arr(P(500, 107), P(578, 178))
  arr(P(610, 178), P(757, 107))
  arr(P(835, 107), P(949, 165))
  arr(P(949, 266), P(1075, 338))

  // ---- 下部：深模型分支 ----
  boxed(9, 600, 171, 716, [Input \ W-500 \ +embedding], fill: rgb("#fcdab7"))
  // 三行卷积 → Dropout → Max pooling
  boxed(212, 391, 416, 478, [Conv. Layer \ window size = 1 \ Units 50])
  boxed(445, 403, 632, 478, [Dropout Layer \ 0.5])
  boxed(682, 403, 843, 478, [Max pooling])
  boxed(212, 615, 416, 702, [Conv. Layer \ window size = 2 \ Units 50])
  boxed(445, 627, 632, 702, [Dropout Layer \ 0.5])
  boxed(681, 627, 843, 702, [Max pooling])
  boxed(212, 838, 416, 925, [Conv. Layer \ window size = 3 \ Units 50])
  boxed(445, 850, 632, 925, [Dropout Layer \ 0.5])
  boxed(681, 850, 843, 925, [Max pooling])

  arr(P(171, 623), P(212, 478))
  arr(P(171, 660), P(212, 615))
  arr(P(171, 700), P(212, 838))
  arr(P(416, 434), P(445, 434))
  arr(P(632, 434), P(682, 434))
  arr(P(416, 658), P(445, 658))
  arr(P(632, 658), P(681, 658))
  arr(P(416, 881), P(445, 881))
  arr(P(632, 881), P(681, 881))
  // 三路池化汇入输出层
  arr(P(843, 434), P(993, 366))
  arr(P(843, 658), P(993, 385))
  arr(P(843, 881), P(993, 400))

  // ---- 输出层 ----
  boxed(992, 326, 1221, 407, [Output Layer \ activation softmax], fill: rgb("#7f86c9"))
})
