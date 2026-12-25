// 多个肿瘤样本的基因表达箱线图（蓝色箱体、黑色中位线、虚线须）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let boxblue = rgb("#a6c8f0")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 92
  let x1 = 940
  let y0 = 20
  let y1 = 858
  // y 轴 0–2000
  let py(v) = y1 - (y1 - y0) * v / 2000
  let n = 34
  let cx(i) = x0 + (x1 - x0) * (i + 0.5) / n
  for i in range(n) {
    let med = 160 + 90 * rnd(i, 1)
    let q3 = med + 520 + 350 * rnd(i, 2)
    let q1 = calc.max(0, med - 120 - 50 * rnd(i, 3))
    let hi = calc.min(2050, q3 + 350 + 500 * rnd(i, 4))
    let lo = calc.max(0, q1 - 40 - 30 * rnd(i, 5))
    let c = cx(i)
    draw.line(P(c, py(lo)), P(c, py(q1)), stroke: (paint: rgb("#333333"), thickness: 0.8pt, dash: "dashed"))
    draw.line(P(c, py(q3)), P(c, py(hi)), stroke: (paint: rgb("#333333"), thickness: 0.8pt, dash: "dashed"))
    draw.rect(P(c - 10, py(q3)), P(c + 10, py(q1)), fill: boxblue, stroke: 1.4pt + rgb("#2a4a7a"))
    draw.line(P(c - 10, py(med)), P(c + 10, py(med)), stroke: 2.6pt + black)
  }
  // 仅显示三个 x 轴标签（与原图一致）
  draw.content(P(cx(6), y1 + 42), text(size: 10pt)[TCGA-CS-4941], anchor: "center")
  draw.content(P(cx(17), y1 + 42), text(size: 10pt)[TCGA-DH-5140], anchor: "center")
  draw.content(P(cx(28), y1 + 42), text(size: 10pt)[TCGA-DU-7290], anchor: "center")
  // y 轴刻度与标签
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + black)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + black)
  for v in (0, 500, 1000, 1500, 2000) {
    draw.line(P(x0 - 8, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 34, py(v)), text(size: 12pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
})
