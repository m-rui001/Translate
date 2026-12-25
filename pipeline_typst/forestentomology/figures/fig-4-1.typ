// 图 4.1 两物种相互作用结果分类矩阵（收益梯度 A / B）
// 原图 886×879 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 886
#let PH = 879
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 3×3 矩阵框
  let x0 = 190
  let x1 = 860
  let y0 = 38
  let y1 = 690
  let cw = (x1 - x0) / 3
  let ch = (y1 - y0) / 3
  draw.rect(P(x0, y0), P(x1, y1), stroke: 2pt + rgb("#222222"))
  for i in (1, 2) {
    draw.line(P(x0 + cw * i, y0), P(x0 + cw * i, y1), stroke: 2pt + rgb("#222222"))
    draw.line(P(x0, y0 + ch * i), P(x1, y0 + ch * i), stroke: 2pt + rgb("#222222"))
  }

  // 单元格文字（行：B 收益 +, 0, -；列：A 收益 -, 0, +）
  let cells = (
    (0, 2, "互利共生"),            // 行 0 (B +), 列 2 (A +)
    (1, 1, "中性"),                // 行 1 (B 0), 列 1 (A 0)
    (1, 2, "偏利共生"),            // 行 1, 列 2
    (2, 0, "竞争"),                // 行 2 (B -), 列 0 (A -)
    (2, 1, "偏害共生"),            // 行 2, 列 1
  )
  for (r, c, lab) in cells {
    draw.content(P(x0 + cw * (c + 0.5), y0 + ch * (r + 0.5)), anchor: "center", text(size: 16pt)[#lab])
  }
  // 右下格：寄生 / 捕食 两行
  draw.content(P(x0 + cw * 2.5, y0 + ch * 2.5 - 42), anchor: "center", text(size: 16pt)[寄生])
  draw.content(P(x0 + cw * 2.5, y0 + ch * 2.5 + 48), anchor: "center", text(size: 16pt)[捕食])

  // 左侧纵轴：符号 +, 0, -（上到下）
  for (r, sym) in ((0, "+"), (1, "0"), (2, "−")) {
    draw.content(P(152, y0 + ch * (r + 0.5)), anchor: "center", text(size: 24pt)[#sym])
  }
  // 左侧竖排轴标题：收益梯度 / 互作中的物种 B
  draw.content(P(98, 330), anchor: "center",
    text(size: 14pt)[#rotate(-90deg, reflow: true)[收益梯度]])
  draw.content(P(44, 430), anchor: "center",
    text(size: 16pt)[#rotate(-90deg, reflow: true)[互作中的物种 B]])

  // 底部横轴：符号 -, 0, +
  for (c, sym) in ((0, "-"), (1, "0"), (2, "+")) {
    draw.content(P(x0 + cw * (c + 0.5), y1 + 48), anchor: "center", text(size: 24pt)[#sym])
  }
  // 底部横排轴标题
  draw.content(P((x0 + x1) / 2, y1 + 112), anchor: "center", text(size: 17pt)[收益梯度])
  draw.content(P((x0 + x1) / 2, y1 + 160), anchor: "center", text(size: 18pt)[互作中的物种 A])
})
