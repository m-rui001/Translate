// 转录起始位点（TSS）周围的 H3K4me3 富集曲线（均值红线 + 置信带）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 162
  let x1 = 650
  let y0 = 154
  let y1 = 758
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [-520, 520]，y ∈ [6.5, 22.5]
  let px(v) = x0 + (x1 - x0) * (v + 520) / 1040
  let py(v) = y1 - (y1 - y0) * (v - 6.5) / 16
  // 均值曲线：左侧 9→10.8，-100 附近谷 7.8，0 后陡升到 18，+160 峰值 20.5，随后下降
  let mean(x) = {
    if x < -120 { 9.7 + 1.1 * calc.exp(-calc.pow((x + 300) / 150, 2)) }
    else if x < 0 { 7.8 + 2.7 * calc.exp(-calc.pow((x + 60) / 70, 2)) + 0.2 }
    else if x < 160 { 7.8 + 12.7 * (1 / (1 + calc.exp(-(x - 35) / 38))) }
    else { 19.9 - 2.6 * (1 - calc.exp(-(x - 160) / 250)) - 0.9 * (x - 160) / 360 }
  }
  // 置信带（上下各 0.9–1.3）
  let up = range(121).map(j => {
    let x = -520 + j * 8.67
    P(px(x), py(calc.min(22.2, mean(x) + 0.85 + 0.4 * rnd(j, 1))))
  })
  let lo = range(121).map(j => {
    let x = 520 - j * 8.67
    P(px(x), py(calc.max(6.7, mean(x) - 0.85 - 0.4 * rnd(j, 2))))
  })
  draw.line(..up, ..lo, close: true, fill: rgb("#f08080").transparentize(35%), stroke: none)
  let mid = range(121).map(j => {
    let x = -520 + j * 8.67
    P(px(x), py(mean(x) + 0.15 * (rnd(j, 3) - 0.5)))
  })
  draw.line(..mid, stroke: 2.2pt + rgb("#e01010"))
  // 刻度
  for v in (-400, -200, 0,200, 400) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 6.4pt)[#v], anchor: "center")
  }
  for v in (10, 15, 20) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 40, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(54, 456), text(size: 6.7pt, rot(-90deg, reflow: true)[H3K4me3 富集]), anchor: "center")
  draw.content(P(406, 900), text(size: 6.7pt)[TSS 周围碱基], anchor: "center")
})
