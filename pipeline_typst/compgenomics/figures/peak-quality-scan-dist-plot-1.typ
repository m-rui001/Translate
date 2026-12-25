// CTCF 峰中基序比例随峰排名（Peak rank）的阶梯状下降曲线。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let x0 = 108
#let x1 = 936
#let y0 = 66
#let y1 = 846
#let px(v) = x0 + (v + 25) / 750 * (x1 - x0)
#let py(v) = y1 - (v + 0.025) / 0.50 * (y1 - y0)
// 阶梯曲线：7 段平台，从 0.45 递减到 0
#let steps = (
  (0.0, 0.45), (100, 0.38), (200, 0.33), (300, 0.27), (400, 0.21),
  (500, 0.15), (600, 0.10), (650, 0.05), (690, 0.025), (710, 0.0),
)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(490, 34), text(size: 9.9pt)[含 CTCF 基序的 CTCF 峰占比], anchor: "center")
  // 网格
  for v in (0.0, 0.1, 0.2, 0.3, 0.4) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 2pt + rgb("#e6e6e6"))
  }
  for v in (0, 200, 400, 600) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 2pt + rgb("#e6e6e6"))
  }
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), P(x0, y0), stroke: 1.8pt + rgb("#111111"))
  // 刻度
  for v in (0.0, 0.1, 0.2, 0.3, 0.4) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.8pt + rgb("#111111"))
    draw.content(P(x0 - 22, py(v)), text(size: 8.9pt)[#v], anchor: "east")
  }
  for v in (0, 200, 400, 600) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.8pt + rgb("#111111"))
    draw.content(P(px(v), y1 + 50), text(size: 8.9pt)[#v], anchor: "center")
  }
  // 阶梯曲线：每个平台宽约 28 像素，高约 24 像素的“粗阶梯”
  let seg-w = 30
  let seg-h = (y1 - y0) * 0.06
  let curx = 0.0
  let cury = 0.45
  // 用粗线沿台阶逐级绘制
  let pts = ()
  for (i, (v, yv)) in steps.enumerate() {
    let xa = v
    let xb = if i + 1 < steps.len() { steps.at(i + 1).at(0) } else { 710 }
    pts.push((px(xa), py(yv)))
    pts.push((px(xb), py(yv)))
    if i + 1 < steps.len() {
      pts.push((px(xb), py(steps.at(i + 1).at(1))))
    }
  }
  // 逐段画粗线
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: 7.5pt + black)
  }
  draw.content(P((x0 + x1) / 2, 922), text(size: 12.0pt, weight: "bold")[峰排名], anchor: "center")
  draw.content(P(34, (y0 + y1) / 2), text(size: 12.0pt, weight: "bold", rot(-90deg, reflow: true)[含基序的峰占比]), anchor: "center")
})
