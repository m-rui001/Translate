// 图 8.12 三种检测器的检测性能曲线（纵轴 0..1，横轴 0..1，图例：检测器 1/2/3）
#set page(width: 9.5cm, height: 9.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 482
#let H = 485
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let c1 = rgb("#c9d02a")
#let c2 = rgb("#2a9a8a")
#let c3 = rgb("#4a1a4a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 30
  let x1 = 466
  let y0 = 20
  let y1 = 422
  // 网格与刻度
  for i in range(0, 11) {
    let x = x0 + i / 10 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.3pt + gl)
    if calc.rem(i, 2) == 0 {
      draw.content(P(x, y1 + 18), anchor: "center", text(size: 10pt, fill: ink)[#(i / 10)])
    }
  }
  for i in range(0, 11) {
    let y = y1 - i / 10 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.3pt + gl)
    if calc.rem(i, 2) == 0 {
      draw.content(P(x0 - 8, y), anchor: "east", text(size: 10pt, fill: ink)[#(i / 10)])
    }
  }
  // 注意：原图 y 轴刻度显示为 0,0.2,...,1.0
  // 三条曲线
  let fx(t) = x0 + t * (x1 - x0)
  let fy(v) = y1 - v * (y1 - y0)
  // 检测器 1（黄绿）：长时间保持 1.0 然后快速下降
  let p1 = ((0.0, 1.0), (0.42, 1.0), (0.46, 0.92), (0.52, 0.82), (0.58, 0.70), (0.64, 0.55), (0.70, 0.46), (0.78, 0.38), (0.86, 0.30), (0.93, 0.20), (1.0, 0.06))
  draw.line(..p1.map(((t, v)) => P(fx(t), fy(v))), stroke: 3.0pt + c1)
  // 检测器 2（青绿）：从约 0.32 开始，中等斜率
  let p2 = ((0.28, 0.73), (0.36, 0.70), (0.48, 0.67), (0.58, 0.60), (0.66, 0.50), (0.72, 0.40), (0.76, 0.28), (0.78, 0.18))
  draw.line(..p2.map(((t, v)) => P(fx(t), fy(v))), stroke: 3.0pt + c2)
  // 检测器 3（深紫）：从 0.1 开始，线性下降到 0.79
  let p3 = ((0.09, 0.95), (0.18, 0.90), (0.28, 0.79), (0.38, 0.65), (0.48, 0.53), (0.58, 0.40), (0.68, 0.33), (0.79, 0.21))
  draw.line(..p3.map(((t, v)) => P(fx(t), fy(v))), stroke: 3.0pt + c3)
  // 图例
  draw.rect(P(42, 296), P(262, 404), fill: white, stroke: 1.0pt + luma(170))
  let leg = ((c1, "检测器 1"), (c2, "检测器 2 检测器 3"), (c3, ""))
  draw.line(P(56, 322), P(92, 322), stroke: 3.0pt + c1)
  draw.line(P(56, 350), P(92, 350), stroke: 3.0pt + c2)
  draw.line(P(56, 378), P(92, 378), stroke: 3.0pt + c3)
  draw.content(P(100, 350), anchor: "west", text(size: 10pt, fill: ink)[检测器 1 检测器 2 检测器 3])
})
