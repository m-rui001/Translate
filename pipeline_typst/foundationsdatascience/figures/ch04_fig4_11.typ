// 图 4.11：网格上的递归划分（坐标轴标出 1、3、7）与右上角的嵌套子网格
#set page(width: 16cm, height: 10.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1976.0
#let PH = 1304.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(75, 35), P(75, 1235), stroke: 1.4pt)
  draw.line(P(75, 1235), P(1265, 1235), stroke: 1.4pt)
  draw.content(P(30, 32), anchor: "center", text(size: 20pt)[$y$])
  draw.content(P(1330, 1215), anchor: "center", text(size: 20pt)[$x$])

  // 网格：x 方向 7 列、y 方向 7 行
  let x0 = 75
  let y0 = 1235
  let sx = 149.0
  let sy = 125.0
  for i in range(1, 8) {
    draw.line(P(x0 + i * sx, 164), P(x0 + i * sx, y0), stroke: 1.1pt)
    draw.line(P(x0, y0 - i * sy), P(x0 + 7 * sx, y0 - i * sy), stroke: 1.1pt)
  }
  // 刻度标签
  for (i, lab) in ((1, "1"), (3, "3"), (7, "7")) {
    draw.content(P(x0 + i * sx, 1275), anchor: "center", text(size: 20pt)[#lab])
  }
  for (i, lab) in ((1, "1"), (3, "3"), (7, "7")) {
    draw.content(P(35, y0 - i * sy), anchor: "center", text(size: 20pt)[#lab])
  }

  // 主对角线方向的阶梯虚线
  for (a, b) in (
    ((x0, y0 - sy), (x0 + sx, y0)),
    ((x0, y0 - 3 * sy), (x0 + sx, y0 - 2 * sy)),
    ((x0 + sx, y0 - 3 * sy), (x0 + 2 * sx, y0 - 2 * sy)),
    ((x0 + 2 * sx, y0 - 3 * sy), (x0 + 3 * sx, y0 - 2 * sy)),
    ((x0, y0 - 7 * sy), (x0 + sx, y0 - 6 * sy)),
    ((x0 + sx, y0 - 7 * sy), (x0 + 2 * sx, y0 - 6 * sy)),
    ((x0 + 2 * sx, y0 - 7 * sy), (x0 + 3 * sx, y0 - 6 * sy)),
    ((x0 + 3 * sx, y0 - 7 * sy), (x0 + 4 * sx, y0 - 6 * sy)),
    ((x0 + 4 * sx, y0 - 7 * sy), (x0 + 5 * sx, y0 - 6 * sy)),
    ((x0 + 5 * sx, y0 - 7 * sy), (x0 + 6 * sx, y0 - 6 * sy)),
    ((x0 + 6 * sx, y0 - 7 * sy), (x0 + 7 * sx, y0 - 6 * sy)),
    ((x0, y0 - 5 * sy), (x0 + sx, y0 - 4 * sy)),
    ((x0 + sx, y0 - 5 * sy), (x0 + 2 * sx, y0 - 4 * sy)),
  ) {
    draw.line(P(..a), P(..b), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  }

  // 右上角的放大了的子网格（3×3 小网格 + 对角虚线）
  let ix0 = 770
  let iy0 = 164
  let ix1 = 1120
  let iy1 = 490
  draw.rect(P(ix0, iy0), P(ix1, iy1), stroke: 1.3pt, fill: white)
  let iw = (ix1 - ix0) / 3
  let ih = (iy1 - iy0) / 3
  for i in range(1, 3) {
    draw.line(P(ix0 + i * iw, iy0), P(ix0 + i * iw, iy1), stroke: 1.1pt)
    draw.line(P(ix0, iy0 + i * ih), P(ix1, iy0 + i * ih), stroke: 1.1pt)
  }
  draw.line(P(ix0, iy0), P(ix1, iy1), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.line(P(ix0 + iw, iy0), P(ix1, iy0 + ih), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))

  // 右侧的楔形指向标记
  draw.line(P(1605, 315), P(1935, 120), stroke: 1.1pt)
  draw.line(P(1605, 315), P(1935, 315), stroke: 1.1pt)
  draw.line(P(1605, 315), P(1935, 510), stroke: 1.1pt)
})
