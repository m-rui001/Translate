// CTCF 峰周围基序出现位置百分比（ggplot2 风格粗黑曲线，0 处红色虚线）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 190
  let x1 = 936
  let y0 = 20
  let y1 = 850
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + rgb("#333333"))
  let px(v) = x0 + (x1 - x0) * (v + 1060) / 2120
  let py(v) = y1 - (y1 - y0) * (v + 0.00012) / 0.00212
  // 网格
  for v in (-1000, -500, 0, 500, 1000) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.2pt + rgb("#ebebeb"))
  }
  for v in (0.0000, 0.0005, 0.0010, 0.0015) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.2pt + rgb("#ebebeb"))
  }
  // 黑色粗曲线：中心高斯峰 + 两侧小肩峰
  let curve = range(161).map(j => {
    let x = -1000 + j * 12.5
    let peak = 0.00176 * calc.exp(-calc.pow(x / 165, 2))
    let shoulder = 0.00014 * (calc.exp(-calc.pow((x - 620) / 160, 2)) + calc.exp(-calc.pow((x + 620) / 160, 2)))
    let base = 0.00010 + 0.00003 * calc.sin(x / 90)
    P(px(x), py(base + peak + shoulder))
  })
  draw.line(..curve, stroke: 9pt + black)
  // 红色虚线（x=0）
  for k in range(25) {
    let ya = 0.00012 + k * 0.000075
    draw.line(P(px(0), py(ya)), P(px(0), py(calc.min(0.0019, ya + 0.000038))), stroke: 7pt + rgb("#f01010"))
  }
  // 刻度
  for v in (-1000, -500, 0, 500, 1000) {
    draw.line(P(px(v), y1), P(px(v), y1 + 12), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 38), text(size: 6.0pt)[#v], anchor: "center")
  }
  for v in (0.0000, 0.0005, 0.0010, 0.0015) {
    draw.line(P(x0 - 12, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 22, py(v)), text(size: 6.0pt)[#v], anchor: "east")
  }
  draw.content(P(70, 420), text(size: 6.7pt, rot(-90deg, reflow: true)[每个位置基序出现比例]), anchor: "center")
  draw.content(P(560, 924), text(size: 7.4pt, weight: "bold")[CTCF 峰周围位置], anchor: "center")
})
