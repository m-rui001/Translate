// 图 4.16 频率响应曲线（蓝线）：1e2..1e5 Hz 对数横轴，纵轴 20..40 dB
#set page(width: 9.5cm, height: 3.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 556
#let H = 211
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let blue = rgb("#1f3fa8")
#let gl = luma(215)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 86
  let x1 = 540
  let y0 = 8
  let y1 = 132
  // 绘图区网格
  for i in range(0, 10) {
    let x = x0 + i / 9 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: (paint: gl, thickness: 0.35pt, dash: (1pt, 2pt)))
  }
  for i in range(0, 5) {
    let y = y0 + i / 4 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + gl)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.7pt + ink)
  // 横轴刻度标签（10²..10⁵）
  draw.content(P(x0 + 15, y1 + 20), anchor: "center", text(size: 10pt, fill: ink)[10#super[2]])
  draw.content(P(x0 + 194, y1 + 20), anchor: "center", text(size: 10pt, fill: ink)[10#super[3]])
  draw.content(P(x0 + 374, y1 + 20), anchor: "center", text(size: 10pt, fill: ink)[10#super[4]])
  draw.content(P(x1, y1 + 20), anchor: "center", text(size: 10pt, fill: ink)[10#super[5]])
  // 纵轴刻度
  draw.content(P(x0 - 14, y0 + 10), anchor: "east", text(size: 10pt, fill: ink)[40])
  draw.content(P(x0 - 14, (y0 + y1) / 2), anchor: "east", text(size: 10pt, fill: ink)[30])
  draw.content(P(x0 - 14, y1 - 8), anchor: "east", text(size: 10pt, fill: ink)[20])
  draw.content(P(280, y1 + 46), anchor: "center", text(size: 11pt, fill: ink)[频率 [Hz]])
  // 曲线：从 ~1.7e4 Hz 处 38 dB 起下降到 8e4 处 27，再微升
  let fx(f) = x0 + (calc.log(f, base: 10) - 2) / 3 * (x1 - x0)
  let fy(v) = y1 - (v - 20) / 20 * (y1 - y0)
  let data = ((17000, 39), (20000, 36), (25000, 33.5), (30000, 31), (36000, 29.8), (42000, 28.8), (50000, 28.2), (60000, 27.6), (70000, 27.2), (80000, 26.9), (90000, 27.1), (100000, 27.4))
  draw.line(..data.map(((f, v)) => P(fx(f), fy(v))), stroke: 1.4pt + blue)
})
