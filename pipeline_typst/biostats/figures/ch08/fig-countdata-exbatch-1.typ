// 批次效应模拟：x1 均匀分布与 x2 右偏的 p 值直方图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 12.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
// 两个分面：y 330..620 与 680..970；x 62..392
#let X(v) = 62 + v * 330
#context canvas({
  bg(u, 480, 640)
  let bars = rgb("#5C5C5C")
  for (pi, y0, y1) in ((0, 42, 310), (1, 342, 610)) {
    gpanel(u, 55, y0, 400, y1, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (y1, y1 - 64, y1 - 128, y1 - 192, y1 - 256))
    for (k, lab) in ((0, "0"), (1, "100"), (2, "200"), (3, "300")) {
      txt(u, 48, y1 - k * 64, lab, size: 10pt, anchor: "east")
    }
    // 横轴标签仅在最下分面显示
    if pi == 1 {
      for (v, lab) in ((0.0, "0.00"), (0.25, "0.25"), (0.5, "0.50"), (0.75, "0.75"), (1.0, "1.00")) {
        txt(u, X(v), y1 + 14, lab, size: 10pt)
      }
      txt(u, 225, y1 + 44, "p 值", size: 14pt)
    }
    // 右侧分面小条
    draw.rect(P(u, 400, y0), P(u, 455, y1), fill: rgb("#D9D9D9"), stroke: none)
    txtr(u, 428, (y0 + y1) / 2, if pi == 0 { "x1" } else { "x2" }, size: 12pt, ang: 90deg)
    // 30 个柱子
    let nb = 30
    for i in range(nb) {
      let x0 = X(i / nb) + 0.6; let x1 = X((i + 1) / nb) - 0.6
      let p = (i + 0.5) / nb
      let h = if pi == 0 { 190 + 25 * (rnd(i, seed: 4) - 0.5) + 15 * calc.sin(p * 37) } else { 65 + 235 * p + 25 * (rnd(i, seed: 9) - 0.5) + 10 * calc.sin(p * 55) }
      draw.rect(P(u, x0, y1), P(u, x1, y1 - h * 256 / 300), fill: bars, stroke: none)
    }
    // 面板白底细边
    draw.rect(P(u, 55, y0), P(u, 400, y1), fill: none, stroke: 0.5pt + white)
  }
  txtr(u, 20, 326, "计数", size: 14pt)
})
