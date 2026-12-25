// 图 6.12 四种海底沉积物的声衰减/反射特性随频率变化（对数频率轴）
#set page(width: 9cm, height: 8.98cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 431
#let H = 430
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(215)
#let c1 = rgb("#8a7a3a")
#let c2 = rgb("#c9a02a")
#let c3 = rgb("#7a5a9a")
#let c4 = rgb("#3a4a8a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 56
  let x1 = 420
  let y0 = 20
  let y1 = 400
  // 对数横轴 10^2..10^5，纵轴 0..40 dB
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + ink)
  for e in range(2, 6) {
    let x = x0 + (e - 2) / 3 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.4pt + gl)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 10pt, fill: ink)[10#super[#e]])
  }
  for db in range(0, 5).map(i => i * 10) {
    let y = y1 - db / 40 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + gl)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 10pt, fill: ink)[#db])
  }
  draw.content(P((x0 + x1) / 2, y1 + 40), anchor: "center", text(size: 11pt, fill: ink)[频率 [Hz]])
  draw.content(P(16, (y0 + y1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[衰减 [dB/m]]))

  // 四条曲线
  let fx(f) = x0 + (calc.log(f, base: 10) - 2) / 3 * (x1 - x0)
  let data = (
    (c1, "粉砂", ((100, 4), (200, 7), (500, 12), (1000, 17), (2000, 22), (5000, 28), (10000, 32), (20000, 35), (50000, 38), (100000, 39.5))),
    (c2, "沙", ((100, 2), (200, 4), (500, 8), (1000, 12), (2000, 17), (5000, 23), (10000, 27), (20000, 31), (50000, 34), (100000, 36))),
    (c3, "石灰岩", ((100, 8), (200, 12), (500, 17), (1000, 21), (2000, 24), (5000, 27), (10000, 29), (20000, 30.5), (50000, 32), (100000, 33))),
    (c4, "玄武岩", ((100, 1), (200, 1.5), (500, 2.5), (1000, 3.5), (2000, 5), (5000, 7), (10000, 9), (20000, 10.5), (50000, 12), (100000, 13))),
  )
  for (col, name, pts) in data {
    draw.line(..pts.map(((f, v)) => P(fx(f), y1 - v / 40 * (y1 - y0))), stroke: 1.6pt + col)
  }
  // 图例
  draw.rect(P(228, 226), P(410, 340), fill: white, stroke: 0.8pt + ink)
  for (i, (col, name, pts)) in data.enumerate() {
    let y = 250 + i * 28
    draw.line(P(240, y), P(284, y), stroke: 1.6pt + col)
    draw.content(P(292, y), anchor: "west", text(size: 10pt, fill: ink)[#name])
  }
})
