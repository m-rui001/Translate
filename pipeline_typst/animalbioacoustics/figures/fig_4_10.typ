// 图 4.10 三类自相关/归一化指标曲线：A（红）、C（黑）、Z（蓝）
#set page(width: 9cm, height: 4.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 453
#let H = 232
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f3fbf")
#let red = rgb("#d02020")
#let gl = luma(205)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 12
  let x1 = 443
  let y0 = 10
  let y1 = 220
  // 网格（点线）
  for i in range(1, 9) {
    let x = x0 + i / 9 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: (paint: gl, thickness: 0.4pt, dash: (1pt, 2pt)))
  }
  for i in range(1, 6) {
    let y = y1 - i / 6 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: (paint: gl, thickness: 0.4pt, dash: (1pt, 2pt)))
  }
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.7pt + ink)
  // 刻度
  for i in range(1, 9) {
    let x = x0 + i / 9 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 - 4), stroke: 0.5pt + ink)
    draw.line(P(x, y0), P(x, y0 + 4), stroke: 0.5pt + ink)
  }
  for i in range(1, 6) {
    let y = y1 - i / 6 * (y1 - y0)
    draw.line(P(x0, y), P(x0 + 4, y), stroke: 0.5pt + ink)
    draw.line(P(x1, y), P(x1 - 4, y), stroke: 0.5pt + ink)
  }
  // 映射：x 0..40，y 0..1.25
  let fx(v) = x0 + v / 40 * (x1 - x0)
  let fy(v) = y1 - v / 1.25 * (y1 - y0)
  // Z 蓝线：几乎水平 1.0
  draw.line(P(fx(0), fy(1.02)), P(fx(40), fy(1.02)), stroke: 1.5pt + blue)
  // A 红线：0 → 在 x≈30 达 1.05 → 末端下降到 0.9
  let pa = ()
  for i in range(0, 201) {
    let v = i / 5
    let y = if v < 30 { 1.05 * calc.pow(v / 30, 0.62) } else { 1.05 - 0.0019 * calc.pow(v - 30, 1.6) }
    pa.push(P(fx(v), fy(y)))
  }
  draw.line(..pa, stroke: 1.7pt + red)
  // C 黑线：从 0.52 开始，x≈15 到 1.0，末端 0.82
  let pc = ()
  for i in range(0, 201) {
    let v = i / 5
    let y = if v < 15 { 0.52 + 0.48 * (1 - calc.pow(1 - v / 15, 2)) } else { 1.0 - 0.0009 * calc.pow(v - 15, 2) }
    pc.push(P(fx(v), fy(y)))
  }
  draw.line(..pc, stroke: 1.7pt + ink)
  // 图例
  draw.rect(P(330, 150), P(430, 212), fill: white, stroke: 0.7pt + ink)
  draw.line(P(340, 162), P(376, 162), stroke: 1.6pt + red)
  draw.content(P(384, 162), anchor: "west", text(size: 11pt, fill: ink)[A])
  draw.line(P(340, 181), P(376, 181), stroke: 1.6pt + ink)
  draw.content(P(384, 181), anchor: "west", text(size: 11pt, fill: ink)[C])
  draw.line(P(340, 200), P(376, 200), stroke: 1.6pt + blue)
  draw.content(P(384, 200), anchor: "west", text(size: 11pt, fill: ink)[Z])
})
