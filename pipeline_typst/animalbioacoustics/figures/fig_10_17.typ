// 图 10.17 13 月龄小鼠各频率听阈：WT（N=5，实心圆）与 HET（N=10，空心圆虚线/误差棒）
#set page(width: 10cm, height: 8.19cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 461
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2a4f9a")
#let grey = luma(140)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(280, 16), anchor: "center", text(size: 11pt, fill: ink)[13 月龄小鼠])
  let x0 = 92
  let x1 = 540
  let y0 = 42
  let y1 = 372
  // 坐标：x 4..32 kHz 对数/线性位置（4,8,16,32 等距），y 0..100 dB
  let freqs = (4, 8, 16, 32)
  let fx(f) = x0 + (freqs.position(x => x == f) + 0.5) / 4.0 * (x1 - x0)
  let fy(v) = y1 - v / 100 * (y1 - y0)
  // 网格与刻度
  for v in range(0, 6).map(i => i * 20) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.35pt + luma(215))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 8pt, fill: ink)[#v])
  }
  for f in freqs {
    draw.line(P(fx(f), y0), P(fx(f), y1), stroke: 0.4pt + luma(225))
    draw.line(P(fx(f), y1), P(fx(f), y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(f), y1 + 17), anchor: "center", text(size: 8pt, fill: ink)[#f])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.0pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 34), anchor: "center", text(size: 9.4pt, fill: ink)[频率（kHz）])
  draw.content(P(24, (y0 + y1) / 2), anchor: "center", text(size: 9.4pt, fill: ink, rotate(-90deg, reflow: true)[听阈（dB re 20 µPa）]))
  // WT（实心圆）
  let wt = ((4, 62), (8, 40), (16, 38), (32, 62))
  let wterr = ((4, 5), (8, 13), (16, 4), (32, 6))
  // HET（空心圆，虚线）
  let het = ((4, 82), (8, 70), (16, 82), (32, 86))
  let hete = ((4, 9), (8, 8), (16, 10), (32, 9))
  // 误差棒（WT 灰）
  for (i, (f, v)) in wt.enumerate() {
    let e = wterr.at(i).at(1)
    draw.line(P(fx(f), fy(v - e)), P(fx(f), fy(v + e)), stroke: 1.0pt + grey)
    draw.line(P(fx(f) - 10, fy(v - e)), P(fx(f) + 10, fy(v - e)), stroke: 1.0pt + grey)
    draw.line(P(fx(f) - 10, fy(v + e)), P(fx(f) + 10, fy(v + e)), stroke: 1.0pt + grey)
  }
  // 误差棒（HET）
  for (i, (f, v)) in het.enumerate() {
    let e = hete.at(i).at(1)
    draw.line(P(fx(f), fy(v - e)), P(fx(f), fy(v + e)), stroke: 1.0pt + luma(170))
    draw.line(P(fx(f) - 10, fy(v - e)), P(fx(f) + 10, fy(v - e)), stroke: 1.0pt + luma(170))
    draw.line(P(fx(f) - 10, fy(v + e)), P(fx(f) + 10, fy(v + e)), stroke: 1.0pt + luma(170))
  }
  // WT 折线（实线）
  draw.line(..wt.map(((f, v)) => P(fx(f), fy(v))), stroke: 1.2pt + ink)
  // HET 折线（虚线）
  draw.line(..het.map(((f, v)) => P(fx(f), fy(v))), stroke: (paint: ink, thickness: 1.1pt, dash: (5pt, 3pt)))
  for (f, v) in wt { draw.circle(P(fx(f), fy(v)), radius: 5 * u, fill: ink, stroke: 1.2pt + ink) }
  for (f, v) in het { draw.circle(P(fx(f), fy(v)), radius: 5 * u, fill: white, stroke: 1.5pt + ink) }
  // 图例
  draw.line(P(150, 432), P(190, 432), stroke: 1.1pt + ink)
  draw.circle(P(170, 432), radius: 4.5 * u, fill: ink, stroke: 1.2pt + ink)
  draw.content(P(200, 432), anchor: "west", text(size: 8.4pt, fill: ink)[WT (N=5)])
  draw.line(P(320, 432), P(360, 432), stroke: (paint: ink, thickness: 1.1pt, dash: (5pt, 3pt)))
  draw.circle(P(340, 432), radius: 4.5 * u, fill: white, stroke: 1.4pt + ink)
  draw.content(P(370, 432), anchor: "west", text(size: 8.4pt, fill: ink)[HET (N=10)])
})
