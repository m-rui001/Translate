// 图 4.11 归一化互相关/相似度曲线：A（红）、C（黑）、Z（蓝）
#set page(width: 8cm, height: 7.19cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 397
#let H = 357
#let u = 8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f3fbf")
#let red = rgb("#d02020")
#let gl = luma(200)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 16
  let x1 = 386
  let y0 = 14
  let y1 = 340
  // 点线网格
  for i in range(0, 11) {
    let x = x0 + i / 10 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: (paint: gl, thickness: 0.4pt, dash: (1pt, 2pt)))
  }
  for i in range(0, 7) {
    let y = y0 + i / 6 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: (paint: gl, thickness: 0.4pt, dash: (1pt, 2pt)))
  }
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.8pt + ink)
  // 底部与左侧密刻度
  for i in range(0, 41) {
    let x = x0 + i / 40 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 - 4), stroke: 0.4pt + ink)
  }
  for i in range(0, 21) {
    let y = y0 + i / 20 * (y1 - y0)
    draw.line(P(x0, y), P(x0 + 4, y), stroke: 0.4pt + ink)
  }
  // 映射：x 0..40，y 0..1.2
  let fx(v) = x0 + v / 40 * (x1 - x0)
  let fy(v) = y1 - v / 1.2 * (y1 - y0)
  // Z 蓝线水平（略高于 1）
  draw.line(P(fx(0), fy(1.08)), P(fx(40), fy(1.08)), stroke: 1.7pt + blue)
  // A 红线：0 起始，S 形上升到 x≈32 峰值 1.06，再略降到 0.95
  let pa = ()
  for i in range(0, 201) {
    let v = i / 5
    let y = if v < 32 { 1.06 * calc.pow(calc.sin(v / 32 * 90deg), 1.25) } else { 1.06 - 0.003 * calc.pow(v - 32, 1.7) }
    pa.push(P(fx(v), fy(y)))
  }
  draw.line(..pa, stroke: 1.9pt + red)
  // C 黑线：0.5 起始，快速上升到 1.05，后缓降
  let pc = ()
  for i in range(0, 201) {
    let v = i / 5
    let y = if v < 18 { 0.52 + 0.53 * (1 - calc.pow(1 - v / 18, 2.2)) } else { 1.05 - 0.0014 * calc.pow(v - 18, 1.7) }
    pc.push(P(fx(v), fy(y)))
  }
  draw.line(..pc, stroke: 1.9pt + ink)
  // 图例（右下角）
  draw.rect(P(288, 245), P(386, 338), fill: white, stroke: 0.7pt + ink)
  draw.line(P(298, 262), P(340, 262), stroke: 1.8pt + red)
  draw.content(P(352, 262), anchor: "west", text(size: 13pt, fill: ink)[A])
  draw.line(P(298, 290), P(340, 290), stroke: 1.8pt + ink)
  draw.content(P(352, 290), anchor: "west", text(size: 13pt, fill: ink)[C])
  draw.line(P(298, 318), P(340, 318), stroke: 1.8pt + blue)
  draw.content(P(352, 318), anchor: "west", text(size: 13pt, fill: ink)[Z])
})
