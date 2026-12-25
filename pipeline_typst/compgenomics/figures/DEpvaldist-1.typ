// 多重检验校正前的基因 p 值分布直方图（ggplot2 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 118
  let x1 = 940
  let y0 = 18
  let y1 = 827
  // 灰色面板
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 网格：x 每 0.25 一条竖线；y 每 1000 一条横线
  let px(v) = x0 + (x1 - x0) * (v + 0.025) / 1.05
  let py(v) = y1 - (y1 - y0) * (v + 200) / 5450
  for v in (0, 0.25, 0.5, 0.75, 1) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.9pt + white)
  }
  for v in (0, 1000, 2000, 3000, 4000, 5000) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.9pt + white)
  }
  // 直方图柱：p 值越接近 0 计数越高，长尾一直延伸到 1
  let bars = (
    (0.000, 5000), (0.005, 980), (0.010, 560), (0.015, 430), (0.020, 410), (0.025, 370),
    (0.035, 310), (0.050, 250), (0.065, 200), (0.080, 185), (0.095, 170), (0.120, 160),
    (0.150, 150), (0.180, 140), (0.210, 130), (0.250, 125), (0.290, 115), (0.330, 105),
    (0.380, 95), (0.430, 90), (0.480, 85), (0.540, 80), (0.600, 78), (0.670, 72),
    (0.740, 68), (0.820, 62), (0.900, 58), (0.975, 55),
  )
  for (v, c) in bars {
    let bw = 0.010
    draw.rect(P(px(v - bw / 2), py(c)), P(px(v + bw / 2), py(0)), fill: rgb("#3a3a3a"), stroke: none)
  }
  // 坐标轴
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.8pt + black)
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + black)
  for v in (0, 0.25, 0.5, 0.75, 1) {
    draw.line(P(px(v), y1), P(px(v), y1 + 7), stroke: 0.8pt + black)
    draw.content(P(px(v), y1 + 24), text(size: 11pt)[#v], anchor: "center")
  }
  for v in (0, 2000, 4000) {
    draw.line(P(x0 - 7, py(v)), P(x0, py(v)), stroke: 0.8pt + black)
    draw.content(P(x0 - 12, py(v)), text(size: 11pt)[#v], anchor: "east")
  }
  draw.content(P(34, 420), text(size: 12pt, rot(-90deg, reflow: true)[计数]), anchor: "center")
  draw.content(P(520, 930), text(size: 12pt)[p 值], anchor: "center")
})
