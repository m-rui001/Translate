// 运动员数据相关矩阵热图（原始顺序，10×10，手写 CeTZ；颜色逐格取自原图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
#let names = ("disc", "weight", "javel", "high", "pole", "长", "m1500", "m400", "m100", "m110")
#let mat = (
(rgb("#005ABD"), rgb("#5776CA"), rgb("#9DA7DD"), rgb("#D6D9EE"), rgb("#ADB5E2"), rgb("#E7E8F3"), rgb("#A4AEDF"), rgb("#D6D9EE"), rgb("#EEEEEE"), rgb("#FBE8D6")),
(rgb("#5776CA"), rgb("#005ABD"), rgb("#8695D6"), rgb("#D6D9EE"), rgb("#96A3DB"), rgb("#D6D9EE"), rgb("#C2C7E5"), rgb("#DEDFF0"), rgb("#FFF2D0"), rgb("#FEE7C4")),
(rgb("#9DA7DD"), rgb("#7D8FD4"), rgb("#005ABD"), rgb("#D9DEF0"), rgb("#BDC3E6"), rgb("#D1D4ED"), rgb("#DEDFF0"), rgb("#D9DEF0"), rgb("#EEEEEE"), rgb("#EEEEEE")),
(rgb("#D6D9EE"), rgb("#D6D9EE"), rgb("#DEDFF0"), rgb("#005ABD"), rgb("#CCD0EB"), rgb("#BDC3E6"), rgb("#FEF5E2"), rgb("#FBE8D6"), rgb("#FFF2D0"), rgb("#FFEDAB")),
(rgb("#ADB5E2"), rgb("#96A3DB"), rgb("#BDC3E6"), rgb("#CCD0EB"), rgb("#005ABD"), rgb("#ADB5E2"), rgb("#EEEEEE"), rgb("#FFEDAB"), rgb("#FFE1A8"), rgb("#FFDE8D")),
(rgb("#B7BEE5"), rgb("#96A3DB"), rgb("#C2C7E5"), rgb("#C6CAE9"), rgb("#005ABD"), rgb("#ADB5E2"), rgb("#EEEEEE"), rgb("#FFEDAB"), rgb("#FFEDAB"), rgb("#FFDE8D")),
(rgb("#E7E8F3"), rgb("#D6D9EE"), rgb("#D1D4ED"), rgb("#BDC3E6"), rgb("#B7BEE5"), rgb("#005ABD"), rgb("#FFEDAB"), rgb("#FFDE8D"), rgb("#FFEA91"), rgb("#FFDE8D")),
(rgb("#A4AEDF"), rgb("#C2C7E5"), rgb("#DEDFF0"), rgb("#FBE8D6"), rgb("#EEEEEE"), rgb("#FFE1A8"), rgb("#005ABD"), rgb("#8695D6"), rgb("#BDC3E6"), rgb("#D6D9EE")),
(rgb("#D6D9EE"), rgb("#DEDFF0"), rgb("#D9DEF0"), rgb("#FBE8D6"), rgb("#FFF0BC"), rgb("#FFDE8D"), rgb("#8695D6"), rgb("#005ABD"), rgb("#8695D6"), rgb("#8A99D7")),
(rgb("#EEEEEE"), rgb("#FEE7C4"), rgb("#EEEEEE"), rgb("#FBE8D6"), rgb("#FFE1A8"), rgb("#FFDE8D"), rgb("#BDC3E6"), rgb("#7D8FD4"), rgb("#005ABD"), rgb("#748AD2")),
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
