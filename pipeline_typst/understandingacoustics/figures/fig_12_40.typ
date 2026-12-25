// 图 12.40 曲线随 ka（0–12）变化（纵轴 0–0.7）
#set page(width: 12.2cm, height: 10.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 747
#let H = 658
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x ka 0..12（左 11，右 735）；y 0..0.7（底 646，顶 12）
#let gx(v) = 11 + 724 * v / 12
#let gy(v) = 646 - 634 * v / 0.7

// 曲线控制点（从原图量取）
#let ctrl = ((0, 0.62), (1.5, 0.585), (3.1, 0.524), (4.8, 0.463), (6.45, 0.402), (8.1, 0.342), (9.76, 0.28), (10.8, 0.22), (11.4, 0.16), (11.8, 0.10), (12, 0.06))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴框
  draw.rect(P(11, 12), P(735, 646), stroke: 1.3pt + ink)
  // y 刻度 0..0.7
  for k in range(8) {
    let v = k * 0.1
    draw.line(P(11, gy(v)), P(20, gy(v)), stroke: 1pt + ink)
    draw.content(P(6, gy(v)), anchor: "east", text(size: 9pt)[#(calc.round(v * 10) / 10)])
  }
  // x 刻度 0..12 步长 2
  for k in range(7) {
    let v = k * 2
    draw.line(P(gx(v), 646), P(gx(v), 637), stroke: 1pt + ink)
    draw.content(P(gx(v), 670), anchor: "center", text(size: 10pt)[#v])
  }
  draw.content(P(370, 710), anchor: "center", text(size: 11pt)[$k a$])
  // 曲线
  let pts = ()
  for i in range(ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    for j in range(10) {
      let t = j / 10
      pts.push(P(gx(x0 + (x1 - x0) * t), gy(y0 + (y1 - y0) * t)))
    }
  }
  draw.line(..pts, stroke: 1.5pt + ink)
})
