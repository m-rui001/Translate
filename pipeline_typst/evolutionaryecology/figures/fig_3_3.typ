// 图 3.3：面积 A 与宽度 w 的关系（先增后减，w=10 处最大）
#set page(width: 8.23cm, height: 6.23cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 972
#let H = 736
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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(148, 10), P(148, 612), stroke: 1.0pt + ink)
  draw.line(P(148, 612), P(948, 612), stroke: 1.0pt + ink)

  // ---- 刻度：横轴 w=0,10,20；纵轴 A=0,50,100 ----
  for x in (148, 548, 948) { draw.line(P(x, 612), P(x, 598), stroke: 1.0pt + ink) }
  for (y, s) in ((40, "100"), (326, "50"), (612, "0")) {
    draw.line(P(148, y), P(162, y), stroke: 1.0pt + ink)
    draw.content(P(134, y), anchor: "east", text(size: 9.5pt, fill: ink)[#s])
  }
  for (x, s) in ((148, "0"), (548, "10"), (948, "20")) {
    draw.content(P(x, 646), anchor: "center", text(size: 9.5pt, fill: ink)[#s])
  }

  // ---- 轴标题 ----
  draw.content(P(38, 328), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[面积 A]))
  draw.content(P(548, 702), anchor: "center", text(size: 10pt, fill: ink)[宽度 w])

  // ---- 曲线：随宽度先升后降（按原图取点）----
  let curve = (
    (148, 612.0), (160, 576.0), (180, 521.5), (200, 470.0), (240, 375.5), (280, 292.5),
    (320, 221.5), (360, 162.0), (400, 114.5), (440, 78.5), (480, 54.0), (520, 41.5),
    (548, 39.5), (560, 40.5), (600, 52.0), (640, 74.5), (680, 108.5), (720, 155.0),
    (760, 212.5), (800, 282.0), (840, 363.5), (880, 456.0), (920, 561.0), (940, 598.0),
    (948, 612.0),
  )
  let pts = ()
  for (x, y) in sm(curve) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.35pt + ink)
})
