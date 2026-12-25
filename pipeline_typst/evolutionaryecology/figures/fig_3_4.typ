// 图 3.4：适应度函数 w(x)（上）及其导数 w'(x)（下），x̂ 为最大值点（导数为 0）
#set page(width: 8.23cm, height: 10.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 828
#let H = 1011
#let u = 8.23 / W
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 样条：把稀疏控制点插值为平滑折线，避免折角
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
#let ink = luma(15)

// 上下两幅共享同一横轴刻度（0,1,x̂,2,3）
#let xticks = ((106, "0"), (332, "1"), (445, $hat(x)$), (557, "2"), (783, "3"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上幅：w(x) =================
  draw.line(P(73, 10), P(73, 411), stroke: 1.0pt + ink)
  draw.line(P(73, 411), P(810, 411), stroke: 1.0pt + ink)
  for (x, _) in xticks { draw.line(P(x, 411), P(x, 398), stroke: 1.0pt + ink) }
  draw.content(P(38, 210), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[适应度 $w(x)$]))

  // w(x)：单峰曲线，峰值在 x̂ = 1.5（局部点 (445,30)）
  let wcurve = (
    (104, 392.0), (110, 383.5), (150, 304.0), (200, 218.5), (250, 149.0), (300, 95.5),
    (350, 58.0), (400, 35.5), (425, 31.0), (445, 29.5), (465, 31.0), (485, 36.5),
    (500, 39.5), (550, 65.0), (600, 106.5), (650, 164.0), (700, 237.5), (750, 326.5),
    (770, 366.5), (780, 387.5), (784, 392.0),
  )
  let pts = ()
  for (x, y) in sm(wcurve) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.2pt + ink)
  // 峰值标记
  draw.circle(P(445, 30), radius: 7 * u, fill: ink, stroke: none)

  // ================= 下幅：w'(x) =================
  draw.line(P(73, 487), P(73, 890), stroke: 1.0pt + ink)
  draw.line(P(73, 890), P(810, 890), stroke: 1.0pt + ink)
  for (x, _) in xticks { draw.line(P(x, 890), P(x, 877), stroke: 1.0pt + ink) }
  draw.content(P(38, 690), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[导数 $w'(x)$]))

  // w'(x)=0 的灰色水平基准线
  draw.line(P(73, 690), P(810, 690), stroke: 0.9pt + luma(128))
  // w'(x)：一条穿过 (445,690) 的直线，在 x̂ 处为零
  draw.line(P(104, 508), P(784, 871), stroke: 1.2pt + ink)
  draw.circle(P(445, 690), radius: 8 * u, fill: ink, stroke: none)

  // 下幅横轴刻度文字
  for (x, lab) in xticks {
    draw.content(P(x, 919), anchor: "center", text(size: 9.5pt, fill: ink)[#lab])
  }
  draw.content(P(445, 991), anchor: "center", text(size: 10.5pt, fill: ink)[$x$])
})
