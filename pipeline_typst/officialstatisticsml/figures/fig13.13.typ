// 图 13.13　六边形分箱散点与边际密度
// 主图：灰色六边形分箱/散点云，黑点为高密度核心；红线（虚线）与蓝线（拟合/阈值线）；
// 顶部与右侧为边际密度曲线（小提琴形），右上有一个空白文本框，无坐标标签。
#set page(width: 15cm, height: 15cm * 599 / 1203, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1203
#let H = 599
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 35
  let x1 = 775
  let y0 = 90
  let y1 = 560
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(60))
  for k in range(0, 9) {
    let xx = x0 + k * (x1 - x0) / 8
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.3pt + luma(225))
    draw.line(P(x0, y0 + k * (y1 - y0) / 8), P(x1, y0 + k * (y1 - y0) / 8), stroke: 0.3pt + luma(225))
  }
  // 顶部边际密度（细长峰）
  let top-pts = ((160, 620), (195, 610), (225, 640), (250, 640), (268, 606), (400, 610), (640, 612))
  let tp = ((60, 70), (150, 62), (250, 48), (360, 42), (520, 40), (720, 38), (770, 48))
  let pts1 = ()
  for i in range(41) {
    let t = i / 40
    let xx = x0 + t * (x1 - x0)
    let yy = 85 - 48 * calc.exp(-calc.pow((t - 0.08) / 0.07, 2)) * (1 - t * 0.5)
    pts1.push((xx, yy))
  }
  for i in range(1, pts1.len()) { draw.line(P(..pts1.at(i - 1)), P(..pts1.at(i)), stroke: 0.9pt + luma(10)) }
  draw.line(P(x0, 85), P(x1, 85), stroke: 0.9pt + luma(10))
  // 右侧边际密度
  let pts2 = ()
  for i in range(41) {
    let t = i / 40
    let yy = y1 - t * (y1 - y0)
    let xx = 785 + 70 * calc.exp(-calc.pow((t - 0.92) / 0.09, 2)) * (1 - 0.3 * t)
    pts2.push((xx, yy))
  }
  draw.line(P(785, y0), P(785, y1), stroke: 0.9pt + luma(10))
  for i in range(1, pts2.len()) { draw.line(P(..pts2.at(i - 1)), P(..pts2.at(i)), stroke: 0.9pt + luma(10)) }
  // 散点云：左下方密集，向右上发散
  for i in range(180) {
    let t = i / 179
    let xx = 0.05 + t * 0.62 + 0.18 * calc.sin(i * 1.7) * (0.3 + t)
    let yy = 0.60 - (xx - 0.05) * 1.15 + 0.16 * calc.cos(i * 2.3) * (0.25 + t)
    let px = x0 + xx * (x1 - x0)
    let py = y1 - yy * (y1 - y0)
    if i < 110 {
      draw.circle(P(px, py), radius: (5.5 - 2.5 * t) * u, fill: luma(10), stroke: none)
    } else {
      draw.circle(P(px, py), radius: 3.6 * u, fill: luma(150), stroke: none)
    }
  }
  // 红色虚线（趋平）与蓝色实线（上升）
  draw.line(P(x0 + 5, y1 - 28), P(x1 - 12, y0 + 72), stroke: 1.3pt + rgb("#d0403a"), dash: (6pt, 3pt))
  draw.line(P(x0 + 5, y1 - 26), P(x1 - 12, y0 + 74), stroke: 1.3pt + rgb("#3a4ab0"))
  // 空白圆角文本框
  draw.rect(P(520, 145), P(650, 188), fill: white, stroke: 1.0pt + luma(20), radius: 8pt)
})
