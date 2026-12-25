// 图 8.3 林龄与物种丰富度估计的关系（散点 + 虚线拟合曲线）
// 原图 904×734 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 904
#let PH = 734
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 观测点：(林龄 年, 估计物种丰富度)
#let pts = (
  (0, 25), (0, 25), (20, 21.7), (48, 22), (58, 20), (70, 19), (78, 10),
  (88, 11), (98, 14), (135, 10), (148, 11), (155, 8), (162, 12), (175, 8),
  (180, 12), (200, 7), (245, 7), (282, 19), (282, 13), (315, 11), (340, 15),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 128
  let x1 = 880
  let y0 = 14
  let y1 = 630

  // 外框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + rgb("#222222"))

  let xOf(v) = x0 + (x1 - x0) * v / 350
  let yOf(v) = y1 - (y1 - y0) * (v - 5) / 22

  // 刻度
  for v in range(0, 351, step: 50) {
    let x = xOf(v)
    draw.line(P(x, y1), P(x, y1 + 10), stroke: 1.4pt)
    draw.content(P(x, y1 + 20), anchor: "north", text(size: 13.8pt)[#v])
  }
  for v in (10, 15, 20, 25) {
    let y = yOf(v)
    draw.line(P(x0, y), P(x0 - 10, y), stroke: 1.4pt)
    draw.content(P(x0 - 20, y), anchor: "center",
      text(size: 13.8pt)[#rotate(-90deg, reflow: true)[#v]])
  }

  // 拟合曲线（虚线）：U 形，最小值约 9.2 @ 200 年
  let curve = ()
  for k in range(101) {
    let t = 350 * k / 100
    let v = 9.1 + 0.00062 * (t - 205) * (t - 205) * (0.55 + 0.45 * t / 350) + 0.5
    curve.push(P(xOf(t), yOf(calc.min(24.5, v))))
  }
  draw.line(..curve, stroke: (paint: rgb("#444444"), thickness: 2.2pt, dash: "dashed"))

  // 观测点（空心圆）
  for (t, v) in pts {
    draw.circle(P(xOf(t), yOf(v)), radius: 13 * u, fill: white, stroke: 2pt + rgb("#333333"))
  }

  // 轴标题
  draw.content(P(500, 704), anchor: "center", text(size: 16.2pt)[林龄（年）])
  draw.content(P(42, 250), anchor: "center",
    text(size: 16.8pt)[#rotate(-90deg, reflow: true)[物种丰富度]])
  draw.content(P(88, 360), anchor: "center",
    text(size: 16.8pt)[#rotate(-90deg, reflow: true)[估计]])
})
