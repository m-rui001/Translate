// 图 12.7 气泡共振频率随半径变化：Eq.(1) 曲线与带误差棒的测量点
#set page(width: 12.0cm, height: 8.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 506
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 1.3..3.6 mm（左 95，右 690）；y 0.8..2.3 kHz（底 455，顶 25）
#let gx(a) = 95 + (690 - 95) * (a - 1.3) / 2.3
#let gy(f) = 455 - (455 - 25) * (f - 0.8) / 1.5

// 测量点 (半径 mm, 频率 kHz, x 误差, y 误差)
#let pts = (
  (1.51, 2.08, 0.05, 0.03), (1.53, 2.02, 0.04, 0.03),
  (1.76, 1.92, 0.04, 0.02), (1.77, 1.90, 0.04, 0.02),
  (1.84, 1.82, 0.06, 0.02), (2.01, 1.64, 0.07, 0.02),
  (2.02, 1.58, 0.06, 0.02), (2.26, 1.46, 0.07, 0.02),
  (2.29, 1.45, 0.07, 0.02), (2.74, 1.17, 0.10, 0.02),
  (2.77, 1.15, 0.09, 0.02), (2.95, 1.08, 0.04, 0.02),
  (3.26, 1.02, 0.05, 0.02),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(95, 25), P(95, 455), stroke: 1.2pt + ink)
  draw.line(P(95, 455), P(690, 455), stroke: 1.2pt + ink)
  // x 刻度 1.5..3.5 步长 0.5
  for k in range(5) {
    let a = 1.5 + k * 0.5
    draw.line(P(gx(a), 455), P(gx(a), 447), stroke: 1pt + ink)
    draw.line(P(gx(a), 25), P(gx(a), 33), stroke: 0.7pt + ink)
    draw.content(P(gx(a), 474), anchor: "center", text(size: 10pt)[#a])
  }
  // y 刻度 0.8..2.2 步长 0.2
  for k in range(8) {
    let f = 0.8 + k * 0.2
    draw.line(P(95, gy(f)), P(103, gy(f)), stroke: 1pt + ink)
    draw.line(P(690, gy(f)), P(682, gy(f)), stroke: 0.7pt + ink)
    draw.content(P(88, gy(f)), anchor: "east", text(size: 10pt)[#f])
  }
  draw.content(P(370, 500), anchor: "center", text(size: 11pt)[气泡半径（mm）])
  draw.content(P(34, 240), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[频率（kHz）]))
  // Eq.(1) 曲线 f = 3.26 / a
  let curve = range(160).map(i => {
    let a = 1.38 + (3.6 - 1.38) * i / 159
    P(gx(a), gy(calc.min(2.3, 3.26 / a)))
  })
  draw.line(..curve, stroke: 1.4pt + ink)
  // 测量点与误差棒
  for (a, f, ex, ey) in pts {
    draw.line(P(gx(a - ex), gy(f)), P(gx(a + ex), gy(f)), stroke: 1pt + ink)
    draw.line(P(gx(a), gy(f + ey)), P(gx(a), gy(f - ey)), stroke: 1pt + ink)
    draw.circle(P(gx(a), gy(f)), radius: 6.5 * u, fill: white, stroke: 1.3pt + ink)
  }
  // 图例框
  draw.rect(P(470, 35), P(675, 105), fill: white, stroke: 1.2pt + ink)
  draw.line(P(480, 58), P(525, 58), stroke: 1.4pt + ink)
  draw.content(P(535, 58), anchor: "west", text(size: 10pt)[式 (1)])
  draw.circle(P(502, 86), radius: 6 * u, fill: white, stroke: 1.3pt + ink)
  draw.content(P(535, 86), anchor: "west", text(size: 10pt)[测量值])
  // (b) 子图标记
  draw.content(P(38, 430), anchor: "center", text(size: 13pt)[(b)])
})
