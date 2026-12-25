// 图 1.6：方波的傅里叶级数逐项逼近（自上而下取 1、3、5、7 项，红色为部分和）
#set page(width: 6.84cm, height: 12.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 957
#let u = 6.84 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#2a4fa8")
#let red = rgb("#c22030")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 四个弯矩面板的分隔线
  let panels = (
    (0, 238.5, 38, 207, 1),
    (238.5, 478, 275, 444, 3),
    (478, 717.5, 511, 681, 5),
    (717.5, 957, 748, 917, 7),
  )
  for (y0, y1, yT, yB, nterms) in panels {
    // 面板上边框
    draw.line(P(0, y0), P(W, y0), stroke: 2.4pt + ink)
    // 面板中线的浅灰中心线
    draw.line(P(0, (yT + yB) / 2), P(W, (yT + yB) / 2), stroke: (paint: luma(170), thickness: 0.8pt))
    // 方波（蓝）：周期 267px，正半周 0..133.5，负半周 133.5..267
    let xl = 0
    let sq = ((0, yT), (133.5, yT), (133.5, yB), (267, yB), (267, yT), (400.5, yT), (400.5, yB), (534, yB), (534, yT), (542, yT))
    draw.line(..sq.map(((x, y)) => P(x, y)), stroke: 2pt + blue)
    // 傅里叶部分和（红）：f(x) = (4A/π) Σ_{k 奇} sin(kωx)/k
    let cy = (yT + yB) / 2
    let A = (yB - yT) / 2
    let pts = range(0, 273).map(i => {
      let x = i * 542 / 272
      let s = 0.0
      for k in range(1, nterms + 1, step: 2) {
        s += calc.sin(k * 2 * calc.pi * x / 267) / k
      }
      let y = cy - A * (4 / calc.pi) * s
      P(x, y)
    })
    draw.line(..pts, stroke: 2pt + red)
  }
  // 最底边
  draw.line(P(0, H), P(W, H), stroke: 2.4pt + ink)
})
