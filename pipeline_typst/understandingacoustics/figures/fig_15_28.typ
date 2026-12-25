// 图 15.28：三条以不同频率比为中心的共振响应曲线（点线、实线、虚线）与 ±5% 处的竖直箭头
#set page(width: 14cm, height: 10.02cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 682
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// x：0.85 @ 65 → 1.15 @ 900；y：0.0 @ 572 → 1.0 @ 12
#let fx(x) = 65 + (x - 0.85) / 0.30 * 835
#let fy(y) = 572 - y * 560

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(65, 572), P(905, 572), stroke: 2pt + ink)
  draw.line(P(65, 572), P(65, 8), stroke: 2pt + ink)
  // x 轴刻度
  for k in range(0, 7) {
    let v = 0.85 + k * 0.05
    let x = fx(v)
    draw.line(P(x, 572), P(x, 582), stroke: 1.6pt + ink)
    draw.content(P(x, 606), anchor: "center", text(size: 16pt, fill: ink)[#str(calc.round(v, digits: 2))])
  }
  // y 轴刻度
  for k in range(0, 6) {
    let v = k * 0.2
    let y = fy(v)
    draw.line(P(55, y), P(65, y), stroke: 1.6pt + ink)
    draw.content(P(47, y), anchor: "east", text(size: 16pt, fill: ink)[#str(calc.round(v, digits: 1))])
  }
  // 三条洛伦兹型共振曲线
  let curve(x0, gam) = range(0, 301).map(i => {
    let x = 0.85 + i / 300 * 0.30
    let yv = 1 / (1 + calc.pow((x - x0) / gam, 2))
    P(fx(x), fy(yv))
  })
  draw.line(..curve(0.965, 0.045), stroke: (paint: ink, thickness: 1.8pt, dash: (3pt, 3pt)))
  draw.line(..curve(1.000, 0.052), stroke: 2.6pt + ink)
  draw.line(..curve(1.035, 0.048), stroke: (paint: ink, thickness: 2.2pt, dash: (10pt, 6pt)))
  // ±5% 处的竖直箭头（上下双向）
  for xv in (0.95, 1.05) {
    let x = fx(xv)
    draw.line(P(x, 12), P(x, 566), stroke: 2.2pt + ink)
    // 上箭头（约 y=0.80）
    draw.line(P(x, fy(0.81)), P(x, fy(0.68)), stroke: 2.4pt + ink)
    // 下箭头（约 y=0.32）
    draw.line(P(x, fy(0.31)), P(x, fy(0.18)), stroke: 2.4pt + ink)
  }
  // 轴标题
  draw.content(P(24, 280), anchor: "center", text(size: 17pt, fill: ink, rotate(-90deg, reflow: true)[速度幅值平方相对值]))
  draw.content(P(480, 666), anchor: "center", text(size: 19pt, fill: ink)[频率比：ω/ω₀])
})
