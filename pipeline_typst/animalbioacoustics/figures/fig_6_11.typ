// 图 6.11 不同归一化高度 h/λ 下某响应量随无量纲参数的饱和曲线
#set page(width: 9cm, height: 9.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 434
#let H = 438
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(215)
#let cols = (rgb("#1f6fb5"), rgb("#c94a1a"), rgb("#e0a01a"), rgb("#7a2a9a"), rgb("#2a8a2a"), rgb("#2a9ac9"), rgb("#8a1a2a"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 44
  let x1 = 428
  let y0 = 16
  let y1 = 424
  // 网格
  for i in range(0, 6) {
    draw.line(P(x0 + i / 5 * (x1 - x0), y0), P(x0 + i / 5 * (x1 - x0), y1), stroke: 0.35pt + gl)
    draw.line(P(x0 + i / 5 * (x1 - x0), y1), P(x0 + i / 5 * (x1 - x0), y1 + 5), stroke: 0.6pt + ink)
  }
  for i in range(0, 6) {
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x1, y0 + i / 5 * (y1 - y0)), stroke: 0.35pt + gl)
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x0 - 5, y0 + i / 5 * (y1 - y0)), stroke: 0.6pt + ink)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.9pt + ink)
  // 曲线：h/λ = 0.02, 0.05, 0.08, 0.11, 0.14, 0.17, 0.2
  let params = (0.02, 0.05, 0.08, 0.11, 0.14, 0.17, 0.2)
  for (k, p) in params.enumerate() {
    let pts = ()
    for i in range(0, 301) {
      let xx = i / 300 * 0.5
      // 归一化响应：随 p 增大而更快上升并饱和
      let scale = 0.06 + p * 4.6
      let v = (1 - calc.exp(-scale * xx * 5.2)) * (0.90 + p * 0.4) + 0.02 * p * calc.sin(xx * 8) * calc.exp(-xx * 2)
      v = calc.min(1.02, calc.max(0, v))
      pts.push(P(x0 + xx / 0.5 * (x1 - x0), y1 - v / 1.05 * (y1 - y0)))
    }
    draw.line(..pts, stroke: 1.5pt + cols.at(k))
  }
  // 图例
  draw.rect(P(58, 28), P(238, 214), fill: white, stroke: 0.8pt + ink)
  for (k, p) in params.enumerate() {
    let y = 48 + k * 25
    draw.line(P(68, y), P(112, y), stroke: 1.5pt + cols.at(k))
    draw.content(P(120, y), anchor: "west", text(size: 11pt, fill: ink)[h/λ = #p])
  }
})
