// 图 5.2：16 封邮件的特征向量、目标概念与假设 h_i 的对比
#set page(width: 16cm, height: 3.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1903.0
#let PH = 458.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 16 列特征的 x 坐标
  let xs = range(16).map(i => 22 + i * 96)
  let target = (0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1)
  let hyp = (0, 1, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 1, 1)

  // 顶部花括号：Not spam / Spam
  let brace(x0, x1, y, label) = {
    draw.line(P(x0, y), P(x0, y + 35), P((x0 + x1) / 2 - 12, y + 35), P((x0 + x1) / 2, y + 22),
      P((x0 + x1) / 2 + 12, y + 35), P(x1, y + 35), P(x1, y), stroke: 1.3pt)
    draw.content(P((x0 + x1) / 2, y - 35), anchor: "center", text(size: 12pt)[#label])
  }
  brace(xs.at(0) - 20, xs.at(7) + 25, 60, [非垃圾邮件])
  brace(xs.at(8) - 20, xs.at(15) + 25, 60, [垃圾邮件])

  // 表头 x_1..x_16
  for (i, x) in xs.enumerate() {
    draw.content(P(x, 120), anchor: "center", text(size: 15pt)[$x_#(i + 1)$])
  }
  draw.content(P(1660, 120), anchor: "center", text(size: 15pt)[邮件])

  // 目标概念行
  for (i, x) in xs.enumerate() {
    draw.content(P(x, 280), anchor: "center", text(size: 15pt)[#target.at(i)])
  }
  draw.content(P(1660, 280), anchor: "center", text(size: 15pt)[目标概念])

  // 假设行
  for (i, x) in xs.enumerate() {
    draw.content(P(x, 400), anchor: "center", text(size: 15pt)[#hyp.at(i)])
  }
  draw.content(P(1660, 400), anchor: "center", text(size: 15pt)[假设 $h_i$])

  // 第 6、10、12 列的箭头标记
  for idx in (5, 9, 11) {
    let x = xs.at(idx)
    // 特征名到目标概念
    draw.line(P(x, 155), P(x, 245), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.6))
    // 目标与假设之间双向
    draw.line(P(x, 305), P(x, 355), stroke: 1.1pt, mark: (both: "stealth", fill: black, scale: 0.6))
    // 假设下方自底向上
    draw.line(P(x, 450), P(x, 425), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.6))
  }
})
