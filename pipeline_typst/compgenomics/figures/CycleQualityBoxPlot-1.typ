// 双样本测序读段每个循环的质量箱线图（ggplot2 风格）。原图 960×576。
#set page(width: 12cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate

#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 分数部分（确定性抖动，避免箱线完全规则）
#let frac(x) = x - calc.floor(x)
// 质量值 → 面板像素 y
#let qy(q, y0, y1) = y1 - (y1 - y0) * (q - 5) / 37

// 单个样本面板：71 个循环的箱线（中位数、上下须）
#let panel(x0, x1, y0, y1, title, drop_start, drop_end) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 白色网格线
  for q in (10, 20, 30, 40) {
    let yy = qy(q, y0, y1)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.7pt + white)
  }
  for c in (1, 8, 15, 22, 29, 36, 43, 50, 57, 64, 71) {
    let xx = x0 + (x1 - x0) * (c - 1) / 70
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.7pt + white)
  }
  // 灰色面板标题条
  draw.rect(P(x0, y0 - 26), P(x1, y0), fill: rgb("#d9d9d9"), stroke: none)
  draw.content(P((x0 + x1) / 2, y0 - 13), text(size: 8pt)[#title], anchor: "center")
  // 每个循环的箱线（黑色细竖线与方框）
  for i in range(71) {
    let xx = x0 + (x1 - x0) * i / 70
    let base = 39.2 - 1.1 * calc.max(0.0, (i - drop_start) / (drop_end - drop_start)) - 1.8 * calc.sin(i / 2.9) - 0.9 * calc.sin(i / 1.3)
    let med = calc.min(39.5, calc.max(35.5, base))
    let lo = if i >= drop_start { 5.0 + 2.0 * frac(i * 0.37) } else { med - 2.2 - 1.0 * frac(i * 0.41) }
    let hi = calc.min(40.0, med + 1.6 + 0.5 * frac(i * 0.53))
    draw.line(P(xx, qy(lo, y0, y1)), P(xx, qy(hi, y0, y1)), stroke: 0.8pt)
    draw.rect(P(xx - 1.7, qy(med + 0.8, y0, y1)), P(xx + 1.7, qy(med - 0.8, y0, y1)), fill: rgb("#2a2a2a"), stroke: none)
  }
  // 面板刻度数字
  for c in (1, 8, 15, 22, 29, 36, 43, 50, 57, 64, 71) {
    let xx = x0 + (x1 - x0) * (c - 1) / 70
    draw.line(P(xx, y1), P(xx, y1 + 5), stroke: 0.6pt + black)
    draw.content(P(xx, y1 + 18), text(size: 7pt)[#c], anchor: "center")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  let x0 = 88
  let x1 = 492
  let x2 = 520
  let x3 = 924
  let y0 = 62
  let y1 = 486
  panel(x0, x1, y0, y1, "ERR127302_1_subset.fastq.gz", 38, 64)
  panel(x2, x3, y0, y1, "ERR127302_2_subset.fastq.gz", 34, 66)
  draw.line(P(x0 - 4, y0), P(x0 - 4, y1), stroke: 0.7pt + black)
  for q in (10, 20, 30, 40) {
    let yy = qy(q, y0, y1)
    draw.line(P(x0 - 10, yy), P(x0 - 4, yy), stroke: 0.6pt + black)
    draw.content(P(x0 - 16, yy), text(size: 7.5pt)[#q], anchor: "east")
  }
  draw.content(P(18, 274), text(size: 9pt, rot(-90deg, reflow: true)[Quality]), anchor: "center")
  draw.content(P(480, 548), text(size: 9pt)[Cycle], anchor: "center")
})
