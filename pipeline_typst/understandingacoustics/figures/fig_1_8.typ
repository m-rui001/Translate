// 图 1.8：不同流速下声压级随频率变化的实验曲线（局部：70–100 dB，2–14 m/s）
#set page(width: 14cm, height: 6.33cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 360
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标：y 值 100 dB @ 18，每 10 dB 对应 70 px；x 像素直接用
#let fy(v) = 18 + (100 - v) * 7

#let marker(kind, x, y) = {
  let s = 5 * u
  let (px, py) = P(x, y)
  if kind == "tri" {
    draw.line((px, py - s), (px + s, py + s), (px - s, py + s), close: true, stroke: 1.6pt + ink)
  } else if kind == "+" {
    draw.line((px - s, py), (px + s, py), stroke: 1.6pt + ink)
    draw.line((px, py - s), (px, py + s), stroke: 1.6pt + ink)
  } else if kind == "x" {
    draw.line((px - s, py - s), (px + s, py + s), stroke: 1.6pt + ink)
    draw.line((px - s, py + s), (px + s, py - s), stroke: 1.6pt + ink)
  } else if kind == "dia" {
    draw.line((px, py - s), (px + s, py), (px, py + s), (px - s, py), close: true, stroke: 1.6pt + ink)
  } else if kind == "star" {
    draw.line((px - s, py), (px + s, py), stroke: 1.6pt + ink)
    draw.line((px, py - s), (px, py + s), stroke: 1.6pt + ink)
    draw.line((px - s * 0.7, py - s * 0.7), (px + s * 0.7, py + s * 0.7), stroke: 1.6pt + ink)
    draw.line((px - s * 0.7, py + s * 0.7), (px + s * 0.7, py - s * 0.7), stroke: 1.6pt + ink)
  } else if kind == "cross" {
    draw.line((px - s, py - s), (px + s, py + s), stroke: 1.6pt + ink)
    draw.line((px - s, py + s), (px + s, py - s), stroke: 1.6pt + ink)
    draw.line((px - s, py), (px + s, py), stroke: 1.6pt + ink)
    draw.line((px, py - s), (px, py + s), stroke: 1.6pt + ink)
  } else {
    draw.line((px - s, py - s), (px + s, py - s), (px - s, py + s), (px + s, py + s), close: true, stroke: 1.6pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框与轴
  draw.line(P(72, 8), P(792, 8), stroke: 2pt + ink)
  draw.line(P(72, 8), P(72, 300), stroke: 2pt + ink)
  draw.line(P(792, 8), P(792, 300), stroke: 2pt + ink)
  // 顶部 x 轴刻度短线
  for k in range(0, 16) {
    let x = 76 + k * 46
    draw.line(P(x, 8), P(x, 18), stroke: 1.2pt + ink)
    draw.line(P(x, 8), P(x, 13), stroke: 1.2pt + ink)
  }
  // y 轴刻度与标签
  for v in (100, 90, 80, 70) {
    let y = fy(v)
    draw.line(P(62, y), P(80, y), stroke: 1.8pt + ink)
    draw.content(P(54, y), anchor: "east", text(size: 17pt, fill: ink)[#v])
  }
  draw.content(P(26, 160), anchor: "center", text(size: 16pt, fill: ink, rotate(-90deg, reflow: true)[参考：20 μPa]))

  // 各流速的下降曲线（局部可见部分）
  let curves = (
    ("Z", 82.5, ((75, 82.5), (100, 81.5), (125, 81.5), (150, 80.5), (175, 78.5), (200, 74.5), (225, 69.5), (245, 66), (255, 63)),
     150, 1),
    ("cross", 78.5, ((75, 78.5), (100, 77.5), (125, 77.5), (150, 76.5), (175, 74.5), (200, 70.5), (225, 66.5), (240, 64)),
     150, 2),
    ("star", 75.5, ((75, 75.5), (100, 75), (125, 74.5), (150, 73.5), (175, 72), (195, 69), (210, 66), (220, 63.5)),
     140, 3),
    ("dia", 72.5, ((75, 72.5), (100, 72), (125, 71.5), (150, 70.5), (170, 68.5), (185, 66), (195, 63.5)),
     130, 4),
    ("x", 68.5, ((75, 68.5), (100, 68), (115, 67), (130, 65), (140, 62)),
     110, 5),
    ("+", 62.5, ((105, 62.5), (112, 61.5))),
  )
  for (kind, y0, pts, ..rest) in curves {
    draw.line(..pts.map(((x, v)) => P(x, fy(v))), stroke: 1.4pt + ink)
    for (x, v) in pts {
      marker(kind, x, fy(v))
    }
  }

  // 右上角图例
  let legend = (("tri", "2"), ("+", "4"), ("x", "6"), ("dia", "8"), ("star", "10"), ("cross", "12"), ("Z", "14"))
  for (i, (kind, lab)) in legend.enumerate() {
    let y = fy(100) + 8 + i * 21
    marker(kind, 478, y)
    draw.content(P(496, y), anchor: "west", text(size: 16pt, fill: ink)[#lab])
    draw.content(P(546, y), anchor: "west", text(size: 16pt, fill: ink)[m/s])
  }
})
