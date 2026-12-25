// 图 9.6 二项试验成功次数的抽样分布直方图（叠加理论概率曲线与两处分位数虚线）
#set page(width: 10.5cm, height: 6.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 588
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let barcol = rgb("#3a5fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110
  let x1 = 930
  let y0 = 30
  let y1 = 510
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  // 映射：x 30..75；y 0..0.105
  let fx(v) = x0 + (v - 30) / 45 * (x1 - x0)
  let fy(v) = y1 - v / 0.105 * (y1 - y0)
  // 网格
  for i in range(0, 6) {
    draw.line(P(x0, fy(i * 0.02)), P(x1, fy(i * 0.02)), stroke: 0.4pt + gl)
    draw.content(P(x0 - 10, fy(i * 0.02)), anchor: "east", text(size: 11pt, fill: ink)[#(i * 0.02)])
  }
  for v in range(0, 10).map(i => 30 + i * 5) {
    draw.line(P(fx(v), y0), P(fx(v), y1), stroke: 0.3pt + gl)
    draw.line(P(fx(v), y1), P(fx(v), y1 + 6), stroke: 0.6pt + ink)
    draw.content(P(fx(v), y1 + 22), anchor: "center", text(size: 11pt, fill: ink)[#v])
  }
  // 直方柱（二项分布 N=20? 中心 50）
  let n = 20
  let p = 0.5
  for k in range(0, n + 1) {
    let mean = 50
    let v = 30 + k * (40 / n) + 0.0
    let prob = (calc.binom(n, k) * calc.pow(p, k) * calc.pow(1 - p, n - k))
    let h = prob * 0.392
    draw.rect(P(fx(v), fy(h)), P(fx(v + 40 / n) - 1, y1), fill: barcol, stroke: 0.5pt + ink)
  }
  // 两处竖直虚线（约 44 与 56）
  draw.line(P(fx(44), y0), P(fx(44), y1), stroke: (paint: ink, thickness: 1.4pt, dash: (8pt, 6pt)))
  draw.line(P(fx(56), y0), P(fx(56), y1), stroke: (paint: ink, thickness: 1.4pt, dash: (8pt, 6pt)))
  // 轴标签
  draw.content(P(48, (y0 + y1) / 2), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[概率]))
  draw.content(P((x0 + x1) / 2, y1 + 60), anchor: "center", text(size: 14pt, fill: ink)[试验结果（成功次数）])
})
