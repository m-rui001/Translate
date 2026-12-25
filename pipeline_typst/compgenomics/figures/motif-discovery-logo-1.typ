// 发现的 DNA 基序序列 Logo（信息含量 0–2，位置 1–14）。原图 960×960。
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 10.0 / 960
#let P(x, y) = (x * u, -y * u)

// 每个位置的字母与信息量高度（自下而上：A/C/G/T 以及各字母高度）
// 与原图一致的碱基颜色：A 绿、C 蓝、G 橙、T 红
#let col = (A: rgb("#20e020"), C: rgb("#2020f0"), G: rgb("#f09020"), T: rgb("#e01010"))
// 每列：[(字母, 高度), ...] 自下而上
#let cols = (
  (("A", 0.08), ("G", 0.08), ("T", 0.05)),
  (("A", 0.14), ("G", 0.05), ("C", 1.02)),
  (("A", 0.14), ("T", 0.14), ("C", 1.02)),
  (("A", 0.65), ("G", 0.10)),
  (("A", 0.30), ("T", 0.08), ("C", 0.58)),
  (("C", 0.22), ("G", 0.12)),
  (("T", 0.12), ("A", 1.22)),
  (("G", 1.28), ("T", 0.12)),
  (("A", 0.35), ("C", 0.18), ("G", 0.88)),
  (("A", 0.10), ("G", 0.48), ("T", 0.86)),
  (("T", 0.42), ("G", 0.95)),
  (("A", 0.35), ("T", 0.18), ("G", 1.02)),
  (("T", 0.18), ("A", 0.30), ("G", 1.02)),
  (("A", 0.35), ("C", 0.38), ("G", 0.55)),
  (("C", 0.32), ("G", 0.42), ("T", 0.28), ("A", 0.82)),
)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 坐标轴：x 位置 1..14，y 信息含量 0..2
  let x0 = 190
  let x1 = 864
  let y0 = 78
  let y1 = 720
  let px(i) = x0 + (x1 - x0) * (i - 0.5) / 14
  let py(v) = y1 - (y1 - y0) * v / 2
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt + black)
  for i in range(1, 15) {
    draw.line(P(px(i), y1), P(px(i), y1 + 18), stroke: 1.2pt + black)
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt + black)
  for v in (0, 0.5, 1, 1.5, 2) {
    draw.line(P(x0 - 16, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 36, py(v)), text(size: 6.5pt)[#v], anchor: "east")
  }
  // 逐列绘制字母（每个字母按高度占据一段，用大号字体近似其高度）
  let cellw = (x1 - x0) / 14
  for (i, stack) in cols.enumerate() {
    let ybottom = y1
    let total = stack.map(s => s.at(1)).sum()
    for (letter, h) in stack {
      let hh = (y1 - y0) * h / 2
      let cy = ybottom - hh / 2
      // 字母字号与堆叠段高度成比例（上限 42pt）
      let fs = calc.max(9pt, calc.min(40pt, hh * u * 1cm * 0.90))
      draw.content(P(px(i + 1), cy), text(size: fs, fill: col.at(letter), weight: "bold")[#letter], anchor: "center")
      ybottom -= hh
    }
  }
  for i in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14) {
    draw.content(P(px(i), y1 + 48), text(size: 5.9pt)[#i], anchor: "center")
  }
  draw.content(P(530, 860), text(size: 6.5pt)[Position], anchor: "center")
  draw.content(P(96, 400), text(size: 7.1pt, rot(-90deg, reflow: true)[信息量]), anchor: "center")
})
