// 两成分 NMF 的多组学整合散点图（dim1 对 dim2，CMS1/CMS3 着色）。原图 960×960。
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
  // 原标题右侧被裁切为 "...multi-omics integra"
  draw.content(P(520, 34), text(size: 6.0pt)[双组分 NMF 多组学整合散点图], anchor: "center")
  let x0 = 110
  let x1 = 750
  let y0 = 60
  let y1 = 880
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 数据坐标：x ∈ [-0.001, 0.029]，y ∈ [-0.0014, 0.0285]
  let px(v) = x0 + (x1 - x0) * (v + 0.001) / 0.030
  let py(v) = y1 - (y1 - y0) * (v + 0.0014) / 0.0299
  for v in (0.00, 0.01, 0.02) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.2pt + white)
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 26), text(size: 5.0pt)[#v], anchor: "center")
  }
  for v in (0.00, 0.01, 0.02) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.2pt + white)
    draw.line(P(x0 - 8, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 16, py(v)), text(size: 5.0pt)[#v], anchor: "east")
  }
  let red = rgb("#e45756")
  let teal = rgb("#18b6b6")
  // 沿一条下降曲线分布的样本点（左高右低）
  for i in range(56) {
    let t = rnd(i, 1)
    let x = 0.0015 + 0.0215 * calc.pow(t, 1.35)
    let ybase = 0.0015 + 0.023 * calc.exp(-x / 0.0052) / 1.0
    let y = calc.max(0.0002, ybase + (rnd(i, 2) - 0.5) * 0.006)
    let is_red = rnd(i, 3) > 0.52 and x < 0.016
    draw.circle(P(px(x), py(y)), radius: 5.2 * u, fill: if is_red { red } else { teal }, stroke: none)
  }
  // 左下/边缘少量红点与低点
  for (x, y) in ((0.0105, 0.0088), (0.0118, 0.0098), (0.0105, 0.0080), (0.0122, 0.0065), (0.0130, 0.0074), (0.0155, 0.0038)) {
    draw.circle(P(px(x), py(y)), radius: 5.2 * u, fill: red, stroke: none)
  }
  draw.content(P(46, 470), text(size: 6.4pt, rot(-90deg, reflow: true)[维度 2]), anchor: "center")
  draw.content(P(430, 930), text(size: 6.4pt)[维度 1], anchor: "center")
  // 图例
  draw.content(P(790, 410), text(size: 5.7pt)[亚型], anchor: "west")
  draw.rect(P(782, 442), P(814, 474), fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 458), radius: 5.5 * u, fill: red, stroke: none)
  draw.content(P(822, 458), text(size: 4.6pt)[CMS1], anchor: "west")
  draw.rect(P(782, 488), P(814, 520), fill: rgb("#ebebeb"), stroke: none)
  draw.circle(P(798, 504), radius: 5.5 * u, fill: teal, stroke: none)
  draw.content(P(822, 504), text(size: 4.6pt)[CMS3], anchor: "west")
})
