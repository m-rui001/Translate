// x 的频数直方图（base R graphics 风格，灰色柱体黑色描边）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 各区间（宽度 0.5）频数：[-3,-2.5):1, [-2.5,-2):0, [-2,-1.5):2, [-1.5,-1):3, [-1,-0.5):13, [-0.5,0):7, [0,0.5):10, [0.5,1):6, [1,1.5):6, [1.5,2):2
#let bin = ((-3.0, 1), (-2.5, 0), (-2.0, 2), (-1.5, 3), (-1.0, 13), (-0.5, 7), (0.0, 10), (0.5, 6), (1.0, 6), (1.5, 2))
#let x0 = 120
#let x1 = 880
#let y0 = 130
#let y1 = 760
#let px(v) = x0 + (v + 3) / 5.0 * (x1 - x0)
#let py(v) = y1 - v / 13.5 * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(480, 74), text(size: 14.2pt, weight: "bold")[x 的直方图], anchor: "center")
  // 坐标轴（base R 的“L”形轴，留白色间隔）
  draw.line(P(x0 - 20, y0), P(x0 - 20, y1), stroke: 2pt + black)
  draw.line(P(x0 - 20, y1 + 40), P(x1, y1 + 40), stroke: 2pt + black)
  // 柱子
  for (v, h) in bin {
    if h > 0 {
      draw.rect(P(px(v), py(h)), P(px(v + 0.5), py(0)), fill: rgb("#c0c0c0"), stroke: 2pt + black)
    }
  }
  // y 刻度 0,2,4,6,8,10,12
  for v in (0, 2, 4, 6, 8, 10, 12) {
    let yy = py(v)
    draw.line(P(x0 - 34, yy), P(x0 - 20, yy), stroke: 2pt + black)
    draw.content(P(x0 - 44, yy), text(size: 9.2pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  // x 刻度 -3..2
  for v in (-3, -2, -1, 0, 1, 2) {
    let xx = px(v)
    draw.line(P(xx, y1 + 40), P(xx, y1 + 56), stroke: 2pt + black)
    draw.content(P(xx, y1 + 88), text(size: 9.9pt)[#v], anchor: "center")
  }
  draw.content(P(500, 926), text(size: 12.8pt)[x], anchor: "center")
  draw.content(P(36, (y0 + y1) / 2), text(size: 13.5pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
})
