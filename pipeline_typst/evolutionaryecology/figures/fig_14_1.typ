// 图 14.1：相关 r 与近交系数 rh 的关系曲线，rh = 1.0 处标出对应点
#set page(width: 8.23cm, height: 6.16cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1010
#let H = 756
#let u = 8.23 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let gray = luma(120)

// Catmull-Rom 样条
#let sm(pts, n: 8) = {
  let out = ()
  let m = pts.len()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(m - 1))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(135, 10), P(135, 635), stroke: 1.2pt + ink)
  draw.line(P(135, 635), P(973, 635), stroke: 1.2pt + ink)
  // r = 0 处灰色竖直参考线
  draw.line(P(553.5, 10), P(553.5, 635), stroke: 0.9pt + gray)

  // 纵轴刻度 0.0~2.5
  for (y, lab) in ((35, "2.5"), (155, "2.0"), (275, "1.5"), (395, "1.0"), (515, "0.5"), (635, "0.0")) {
    draw.line(P(135, y), P(147, y), stroke: 1.2pt + ink)
    draw.content(P(120, y), anchor: "east", text(size: 10pt, fill: ink)[#lab])
  }
  // 横轴刻度 -0.2, 0.0, 0.2
  for (x, lab) in ((140, "-0.2"), (553, "0.0"), (971, "0.2")) {
    draw.line(P(x, 635), P(x, 620), stroke: 1.2pt + ink)
    draw.content(P(x, 663), anchor: "center", text(size: 10pt, fill: ink)[#lab])
  }
  draw.content(P(554, 727), anchor: "center", text(size: 11pt, fill: ink)[$r$])
  draw.content(P(27, 325), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[rh]))

  // ---- 水平点线 rh = 1.0 ----
  draw.line(P(135, 395), P(973, 395), stroke: (paint: ink, thickness: 0.8pt, dash: (0.8pt, 2.0pt)))

  // ---- 曲线：随 r 增大单调下降、凹向上 ----
  let cv = ((135, 133), (140, 137.5), (200, 184), (260, 224), (320, 260), (380, 292), (440, 320.5), (500, 345.5), (560, 368), (620, 388), (680, 406.5), (740, 422.5), (800, 437.5), (860, 450.5), (920, 462.5), (973, 473))
  let pts = ()
  for (x, y) in sm(cv) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.1pt + ink)

  // rh = 1.0 处的实心点
  draw.circle(P(640, 395), radius: 10 * u, fill: ink, stroke: none)
})
