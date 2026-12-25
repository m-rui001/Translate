// 不同多重检验校正方法得到的校正 P 值与原始 P 值的关系（base R graphics 风格）。原图 960×960。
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
  let x0 = 160
  let x1 = 878
  let y0 = 156
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x,y ∈ [-0.05, 1.05]
  let px(v) = x0 + (x1 - x0) * (v + 0.05) / 1.10
  let py(v) = y1 - (y1 - y0) * (v + 0.05) / 1.10
  // 黑色 q-value 曲线：y ≈ 0.92 * x^0.38（在 x~0.9 处略平）
  let qv = range(101).map(j => {
    let x = j / 100
    let y = calc.min(1.0, 0.93 * calc.pow(x, 0.36))
    P(px(x), py(y))
  })
  draw.line(..qv, stroke: 5.0pt + black)
  // 蓝色 FDR (BH) 曲线：y ≈ 1 - (1-x)^1.7
  let bh = range(101).map(j => {
    let x = j / 100
    let y = 1 - calc.pow(1 - x, 1.75)
    P(px(x), py(y))
  })
  draw.line(..bh, stroke: 5.0pt + rgb("#1010f0"))
  // 红色 Bonferroni：x≈0 竖排点 + y=1 顶部横排点
  for k in range(18) {
    let y = k / 17
    draw.circle(P(px(0.0), py(y)), radius: 8 * u, fill: rgb("#f01010"), stroke: none)
  }
  // 顶部横排点（自 x≈0.02 到 1.0）
  for k in range(112) {
    let x = 0.012 + 0.985 * k / 111
    draw.circle(P(px(x), py(1.0)), radius: 8 * u, fill: rgb("#f01010"), stroke: none)
  }
  // 刻度
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 6.0pt)[#v], anchor: "center")
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 6.0pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(48, 458), text(size: 6.7pt, rot(-90deg, reflow: true)[校正 P 值]), anchor: "center")
  draw.content(P(520, 910), text(size: 6.7pt)[原始 P 值], anchor: "center")
  // 图例框
  draw.rect(P(640, 600), P(868, 750), fill: white, stroke: 1.4pt + black)
  let leg = (("q 值", "#000000", 630), ("FDR (BH)", "#1010f0", 676), ("Bonferroni", "#f01010", 722))
  for (nm, col, yy) in leg {
    draw.rect(P(656, yy - 9), P(680, yy + 5), fill: rgb(col), stroke: 1.0pt + black)
    draw.content(P(698, yy), text(size: 6.0pt)[#nm], anchor: "west")
  }
})
