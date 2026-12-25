// 图 10.7　数据集中 NACE 第 4 级类别的频率
// 直方图：按频率降序排列的 700 余个类别，前若干类频率极高，随后长尾衰减；
// 柱色由红经橙、黄、绿到蓝紫渐变。
#set page(width: 15cm, height: 15cm * 905 / 1192, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1192
#let H = 905
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 120
  let x1 = 1145
  let y0 = 45
  let y1 = 800
  let ph = y1 - y0

  // 浅灰绘图区与水平网格
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#efefef"), stroke: none)
  for k in range(0, 9) {
    let yy = y1 - ph * k / 8
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + luma(200))
    draw.content(P(x0 - 10, yy), anchor: "east", text(size: 7.6pt, fill: luma(30))[#(k * 5000)])
  }
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.8pt + luma(20))
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + luma(20))

  // 纵轴标题（旋转）
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.6pt, fill: luma(20))[Frequency in the dataset]))
  // 横轴标题
  draw.content(P((x0 + x1) / 2, y1 + 48), text(size: 8.6pt, fill: luma(20))[NACE level 4 class])

  // 700 个类别，按幂律衰减模拟原图长尾；颜色按名次从红→黄→绿→蓝
  let nb = 700
  let bw = (x1 - x0) / nb
  for i in range(nb) {
    let t = i / (nb - 1)
    // 近似原图：第 1 根约 39000，第 10 根约 12000，前 50 根快速降到 4000，之后长尾
    let v = 39000 * (0.18 + 0.82 * calc.pow(1 - t, 8.0)) * calc.pow(1 - t, 1.4)
    let h = v / 40000 * ph
    if h < 2.0 { h = 2.0 }
    let col = if t < 0.06 { rgb("#d94a5a") } else if t < 0.16 { rgb("#e6914a") } else if t < 0.32 { rgb("#e8c34a") } else if t < 0.52 { rgb("#8fc45a") } else if t < 0.72 { rgb("#5ab7a0") } else if t < 0.88 { rgb("#5a8fc4") } else { rgb("#7a5ac4") }
    // 简化：小柱用细竖线绘制
    draw.line(P(x0 + i * bw + bw / 2, y1), P(x0 + i * bw + bw / 2, y1 - h), stroke: 0.65pt + col)
  }
  // 横轴刻度
  for k in range(1, 7) {
    let xx = x0 + (x1 - x0) * k / 7
    draw.line(P(xx, y1), P(xx, y1 + 5), stroke: 0.5pt + luma(20))
  }
})
