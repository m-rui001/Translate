// 图 3.5：两种递增形状（左：递增速率递减；右：S 形）
#set page(width: 11.17cm, height: 6.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1288
#let H = 788
#let u = 11.17 / W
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

// 单幅面板：垂直轴 x0、水平轴 y0、横轴刻度位置与曲线数据
#let panel(x0, y0, xend, ticks, curve, title, xlab_x) = {
  draw.line(P(x0, 60), P(x0, y0), stroke: 1.0pt + ink)
  draw.line(P(x0, y0), P(xend, y0), stroke: 1.0pt + ink)
  for (tx, lab) in ticks {
    draw.line(P(tx, y0), P(tx, y0 - 18), stroke: 1.0pt + ink)
    draw.content(P(tx, y0 + 32), anchor: "center", text(size: 9.5pt, fill: ink)[#lab])
  }
  draw.content(P(x0 - 40, (60 + y0) / 2), anchor: "center", text(size: 9.5pt, fill: ink, rotate(-90deg, reflow: true)[$f(x)$]))
  draw.content(P(xlab_x, y0 + 88), anchor: "center", text(size: 9.5pt, fill: ink)[$x$])
  draw.content(P((x0 + xend) / 2, 28), anchor: "center", text(size: 11pt, fill: ink)[#title])
  let pts = ()
  for (x, y) in sm(curve) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.3pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左面板：递增速率递减（上凸）----
  let left-curve = (
    (100, 608.0), (110, 571.5), (120, 537.0), (140, 475.0), (160, 422.0), (180, 375.5),
    (200, 336.0), (230, 285.5), (260, 245.0), (300, 203.5), (340, 172.0), (380, 148.0),
    (420, 130.5), (460, 117.5), (500, 107.5), (540, 100.0), (580, 94.5), (592, 92.5),
  )
  panel(68, 667, 613, ((100, "0"), (260, "1"), (420, "2"), (580, "3")), left-curve, [递增速率递减], 340)

  // ---- 右面板：S 形（先凸后凹）----
  let right-curve = (
    (760, 638.0), (770, 636.5), (780, 635.0), (800, 630.5), (840, 616.0), (880, 588.5),
    (920, 540.5), (960, 465.5), (1000, 369.5), (1040, 272.5), (1080, 195.5), (1120, 145.5),
    (1160, 117.0), (1200, 102.0), (1240, 94.5), (1246, 93.5),
  )
  panel(727, 667, 1275, ((760, "0"), (920, "1"), (1078, "2"), (1238, "3")), right-curve, [S 形], 1000)
})
