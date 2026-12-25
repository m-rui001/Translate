// 运动员数据相关矩阵热图（聚类后顺序，10×10，手写 CeTZ；颜色逐格取自原图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
#let names = ("m110", "m100", "长", "pole", "high", "m400", "m1500", "weight", "disc", "javel")
#let mat = (
(rgb("#005ABD"), rgb("#7E90D4"), rgb("#96A2DB"), rgb("#929ED9"), rgb("#B7BEE5"), rgb("#8898D7"), rgb("#D6D9EE"), rgb("#BFC4E7"), rgb("#D6D9EE"), rgb("#E3E5F2")),
(rgb("#7E90D4"), rgb("#005ABD"), rgb("#8898D7"), rgb("#A4AEDF"), rgb("#D6D9EE"), rgb("#7E90D4"), rgb("#C6CAE9"), rgb("#C6CAE9"), rgb("#E9EAF3"), rgb("#E3E5F2")),
(rgb("#96A2DB"), rgb("#8898D7"), rgb("#005ABD"), rgb("#AFB6E3"), rgb("#BFC4E7"), rgb("#929ED9"), rgb("#A4AEDF"), rgb("#D6D9EE"), rgb("#EBEAEA"), rgb("#CDD2EC")),
(rgb("#929ED9"), rgb("#A4AEDF"), rgb("#B7BEE5"), rgb("#005ABD"), rgb("#CBCFEB"), rgb("#B7BEE5"), rgb("#EBECF4"), rgb("#96A2DB"), rgb("#B7BEE5"), rgb("#BFC4E7")),
(rgb("#B7BEE5"), rgb("#D6D9EE"), rgb("#BFC4E7"), rgb("#CBCFEB"), rgb("#005ABD"), rgb("#E3E5F2"), rgb("#D6D9EE"), rgb("#DEE0F0"), rgb("#D1D4ED"), rgb("#DEE0F0")),
(rgb("#B7BEE5"), rgb("#D6D9EE"), rgb("#BFC4E7"), rgb("#C6CAE9"), rgb("#005ABD"), rgb("#DEE0F0"), rgb("#DEE0F0"), rgb("#D6D9EE"), rgb("#D6D9EE"), rgb("#D6D9EE")),
(rgb("#8898D7"), rgb("#7E90D4"), rgb("#929ED9"), rgb("#B7BEE5"), rgb("#E3E5F2"), rgb("#005ABD"), rgb("#8695D6"), rgb("#FBE8D3"), rgb("#FFF2D2"), rgb("#FBE8D3")),
(rgb("#D6D9EE"), rgb("#C6CAE9"), rgb("#A4AEDF"), rgb("#E9EAF3"), rgb("#D6D9EE"), rgb("#8695D6"), rgb("#005ABD"), rgb("#FFEFB7"), rgb("#FFE4A7"), rgb("#FFF5DF")),
(rgb("#BFC4E7"), rgb("#C6CAE9"), rgb("#D6D9EE"), rgb("#96A2DB"), rgb("#DEE0F0"), rgb("#FBE8D3"), rgb("#FFF1C3"), rgb("#005ABD"), rgb("#5776CA"), rgb("#7E90D4")),
(rgb("#D6D9EE"), rgb("#E9EAF3"), rgb("#EBEAEA"), rgb("#AFB6E3"), rgb("#D1D4ED"), rgb("#FBE8D3"), rgb("#FFE4A7"), rgb("#5776CA"), rgb("#005ABD"), rgb("#9DA7DD")),
)
#context canvas({
  bg(u, 640, 560)
  // 10×10 单元格
  for r in range(10) {
    for c in range(10) {
      let x = 78 + c * 33.05; let y = 82 + r * 32.9
      draw.rect(P(u, x, y), P(u, x + 32.6, y + 32.5), fill: mat.at(r).at(c), stroke: 0.4pt + white)
    }
  }
  // 右侧行名
  for r in range(10) { txt(u, 414, 82 + r * 32.9 + 16.5, names.at(r), size: 10pt, anchor: "west") }
  // 左侧聚类树（从叶到根折线）
  let ly(r) = 82 + r * 32.9 + 16.5
  let merges = ((66, 0, 1), (62, 2, 3), (58, 0, 3), (52, 4, 5), (56, 6, 7), (54, 8, 9), (50, 6, 9), (46, 4, 9), (40, 0, 9), (28, 0, 9), (14, 0, 9))
  // 简化树：画若干横线与竖线
  for (mx, a, b) in ((66, 0, 1), (62, 2, 3), (56, 4, 5), (58, 6, 7), (55, 8, 9)) {
    ln(u, mx, ly(a), 77, ly(a), stroke: 1.0pt + black); ln(u, mx, ly(b), 77, ly(b), stroke: 1.0pt + black); ln(u, mx, ly(a), mx, ly(b), stroke: 1.0pt + black)
  }
  ln(u, 62, ly(1), 62, ly(2), stroke: 1.0pt + black); ln(u, 58, 78, 62, 78, stroke: 1.0pt + black); ln(u, 58, 78, 58, 78, stroke: 1.0pt + black)
  ln(u, 56, ly(5), 44, ly(5), stroke: 1.0pt + black); ln(u, 56, ly(4), 56, ly(5) + 0, stroke: 1.0pt + black)
  ln(u, 48, ly(7), 44, ly(7), stroke: 1.0pt + black); ln(u, 48, ly(8), 48, ly(9), stroke: 1.0pt + black)
  ln(u, 36, 98, 36, 403, stroke: 1.0pt + black); ln(u, 36, 98, 50, 98, stroke: 1.0pt + black); ln(u, 36, 403, 44, 403, stroke: 1.0pt + black)
  ln(u, 14, 250, 36, 250, stroke: 1.0pt + black)
  // 顶部聚类树
  let cx(c) = 78 + c * 33.05 + 16.5
  for (h, a, b) in ((66, 0, 1), (60, 2, 3), (56, 4, 5), (62, 6, 7), (58, 8, 9)) {
    ln(u, cx(a), h, cx(a), 81, stroke: 1.0pt + black); ln(u, cx(b), h, cx(b), 81, stroke: 1.0pt + black); ln(u, cx(a), h, cx(b), h, stroke: 1.0pt + black)
  }
  ln(u, 48, 66, 48, 58, stroke: 1.0pt + black); ln(u, 48, 58, 44, 58, stroke: 1.0pt + black)
  ln(u, 44, 56, 44, 60, stroke: 1.0pt + black); ln(u, 44, 60, 58, 60, stroke: 1.0pt + black)
  ln(u, 40, 58, 40, 62, stroke: 1.0pt + black); ln(u, 40, 62, 58, 62, stroke: 1.0pt + black)
  ln(u, 28, 40, 28, 66, stroke: 1.0pt + black); ln(u, 28, 40, 40, 40, stroke: 1.0pt + black); ln(u, 28, 66, 48, 66, stroke: 1.0pt + black)
  // 右侧色条
  let stops = ((0, 90, 189), (141, 160, 220), (238, 238, 238), (255, 225, 168), (255, 210, 120))
  for k in range(0, 100) {
    let t = k / 99; let idx = calc.min(3, int(t * 4)); let f = (t - idx / 4) * 4
    let a = stops.at(idx); let b = stops.at(idx + 1)
    let cc = rgb(int(a.at(0) + (b.at(0) - a.at(0)) * f), int(a.at(1) + (b.at(1) - a.at(1)) * f), int(a.at(2) + (b.at(2) - a.at(2)) * f))
    draw.rect(P(u, 505, 82 + k * 3.3), P(u, 522, 85.3 + k * 3.3), fill: cc, stroke: none)
  }
  txt(u, 542, 76, "相关性", size: 13pt, anchor: "west")
  for (yy, lab) in ((82, "1"), (164, "0.5"), (247, "0"), (329, "-0.5"), (412, "-1")) {
    ln(u, 522, yy, 527, yy, stroke: 0.6pt + rgb("#333333"))
    txt(u, 530, yy, lab, size: 10pt, anchor: "west")
  }
})
