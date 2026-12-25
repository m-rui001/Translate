// 图 3.6 不同 Hunter 腐朽等级下倒木蓄积量（按处理 T0–T3 分组柱状图）
// 原图 1377×962 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1377
#let PH = 962
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 图例：处理编号与填充
#let styles = (
  ("T0", rgb("#FFFFFF")),
  ("T1", rgb("#8C8C8C")),
  ("T2", rgb("#C8C8C8")),
  ("T3", rgb("#2B2B2B")),
)

// 各腐朽等级的 4 个处理均值及误差（自原图量取近似值）
#let data = (
  (1, ((0.8, 0.5), (0.4, 0.3), (0.3, 0.3), (0.2, 0.2))),
  (2, ((11.0, 2.0), (0.5, 0.3), (1.0, 0.5), (1.6, 0.9))),
  (3, ((66.0, 12.0), (13.0, 3.5), (11.0, 5.0), (13.5, 6.0))),
  (4, ((47.0, 9.0), (23.0, 4.0), (15.0, 4.0), (14.5, 2.5))),
  (5, ((13.0, 4.0), (13.0, 3.0), (14.5, 2.5), (11.5, 2.0))),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  let x0 = 126
  let x1 = 1355
  let y0 = 16
  let y1 = 835
  // y 轴刻度 0–90（每 10）
  for v in range(0, 91, step: 10) {
    let y = y1 - (y1 - y0) * v / 90
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 0.8pt)
    draw.content(P(x0 - 16, y), anchor: "east", text(size: 9pt)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1pt)

  // 分组柱：5 个等级，组心等距
  let g0 = 300
  let g1 = 1265
  let gpitch = (g1 - g0) / 5
  let bw = 44
  let gap = 6
  for (gi, (grade, vals)) in data.enumerate() {
    let gx = g0 + gpitch * gi
    // 组内 4 根柱居中
    let totalW = 4 * bw + 3 * gap
    for (ti, (mean, err)) in vals.enumerate() {
      let bx = gx - totalW / 2 + ti * (bw + gap)
      let (name, col) = styles.at(ti)
      let yTop = y1 - (y1 - y0) * mean / 90
      let yErrHi = y1 - (y1 - y0) * (mean + err) / 90
      let yErrLo = y1 - (y1 - y0) * (mean - err) / 90
      draw.rect(P(bx, yTop), P(bx + bw, y1), fill: col, stroke: 0.8pt + rgb("#444444"))
      // 误差线（带上下横帽）
      let xc = bx + bw / 2
      draw.line(P(xc, yErrHi), P(xc, yErrLo), stroke: 0.8pt)
      draw.line(P(xc - 8, yErrHi), P(xc + 8, yErrHi), stroke: 0.8pt)
      draw.line(P(xc - 8, yErrLo), P(xc + 8, yErrLo), stroke: 0.8pt)
    }
    // 组标签
    draw.content(P(gx, y1 + 34), anchor: "north", text(size: 10pt)[#grade])
  }

  // 图例（左上）
  let lx = 256
  let ly = 88
  for (i, (name, col)) in styles.enumerate() {
    let yy = ly + i * 66
    draw.rect(P(lx, yy), P(lx + 40, yy + 36), fill: col, stroke: 1pt + rgb("#444444"))
    draw.content(P(lx + 56, yy + 18), anchor: "west", text(size: 10pt)[#name])
  }

  // y 轴标题（竖排）
  draw.content(P(42, (y0 + y1) / 2), anchor: "center",
    text(size: 11pt)[#rotate(-90deg, reflow: true)[倒木蓄积（×10#super[3] m#super[3] / ha）]])
  // x 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 82), anchor: "north",
    text(size: 11pt)[Hunter 腐朽等级])
})
