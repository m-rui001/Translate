// 图 5.12 倍频程噪声穿过茂密植被三个距离后的衰减（10-20 m、100 m、200 m）
// 原图：figures/fig_5_12.png（756×579）
#set page(width: 11.5cm, height: 11.5 * 579 / 756 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 756
#let H = 579
#let u = 11.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let green = rgb("#219e4b")
#let red = rgb("#e0301e")
#let gridc = luma(222)

// 数据坐标 → 像素坐标（由原图轴线与刻度标定）
#let fx(f) = 112 + f * (723 - 112) / 8000
#let fy(v) = 436.5 - v * 13.95

// 标记绘制
#let marker(x, y, kind, col) = {
  if kind == "circle" {
    draw.circle(P(x, y), radius: 5.6 * u, fill: col, stroke: 1.0pt + ink)
  } else if kind == "triangle" {
    draw.line(..(P(x - 6.5, y - 5.5), P(x + 6.5, y - 5.5), P(x, y + 6.5)), close: true, fill: col, stroke: 1.0pt + ink)
  } else {
    draw.rect(P(x - 5.6, y - 5.6), P(x + 5.6, y + 5.6), fill: col, stroke: 1.0pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 97
  let x1 = 739
  let y0 = 17
  let y1 = 478

  // 水平网格（每 1 dB）与竖直网格（每 2000 Hz）
  for v in range(0, 31) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.35pt + gridc)
  }
  for f in range(0, 5) {
    draw.line(P(fx(f * 2000), y0), P(fx(f * 2000), y1), stroke: 0.35pt + gridc)
  }
  // 绘图区边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.8pt + ink)

  // x 轴刻度与标签
  for f in range(0, 5) {
    let xx = fx(f * 2000)
    draw.line(P(xx, y1), P(xx, y1 + 6), stroke: 0.7pt + ink)
    draw.content(P(xx, y1 + 28), anchor: "center", text(size: 10pt, fill: ink)[#(f * 2000)])
  }
  draw.content(P((fx(0) + fx(8000)) / 2, 548), anchor: "center", text(size: 11pt, fill: ink)[倍频程中频频率 [Hz]])
  // y 轴刻度与标签（每 5 dB）
  for v in range(0, 7).map(i => i * 5) {
    draw.line(P(x0 - 6, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 10, fy(v)), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  draw.content(P(36, (y0 + y1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[植被衰减 [dB]]))

  // 三组数据：10-20 m（黑圆）、100 m（红三角）、200 m（绿方块）
  let d1 = ((63, 0.1), (125, 0.1), (250, 1.0), (500, 1.0), (1000, 1.0), (2000, 1.0), (4000, 2.0), (8000, 3.0))
  let d2 = ((63, 2.0), (125, 3.0), (250, 4.0), (500, 5.0), (1000, 6.0), (2000, 8.0), (4000, 9.0), (8000, 12.0))
  let d3 = ((63, 4.0), (125, 6.0), (250, 8.0), (500, 10.0), (1000, 12.0), (2000, 16.0), (4000, 18.0), (8000, 24.0))
  for (data, col, kind) in ((d1, ink, "circle"), (d2, red, "triangle"), (d3, green, "rect")) {
    let pts = data.map(((f, v)) => (fx(f), fy(v)))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + ink)
    for p in pts { marker(p.at(0), p.at(1), kind, col) }
  }

  // 图例（右上角）
  draw.rect(P(577, 144), P(738, 242), fill: white, stroke: 0.8pt + ink)
  let items = (([10-20 m], ink, "circle"), ([100 m], red, "triangle"), ([200 m], green, "rect"))
  for (i, (txt, col, kind)) in items.enumerate() {
    let yy = 169 + i * 26
    draw.line(P(585, yy), P(635, yy), stroke: 1.0pt + ink)
    marker(610, yy, kind, col)
    draw.content(P(625, yy), anchor: "west", text(size: 10pt, fill: ink)[#txt])
  }
})
