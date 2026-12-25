// 图 4.2：等位基因频率 p(t) 随时间（世代）的轨迹，渐近趋于平衡频率 p̂
#set page(width: 9.99cm, height: 6.55cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1145
#let H = 751
#let u = 9.99 / W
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
  draw.line(P(135, 10), P(135, 627), stroke: 1.0pt + ink)
  draw.line(P(135, 627), P(1113, 627), stroke: 1.0pt + ink)

  // 纵轴刻度 0~1.0
  for (y, s) in ((627, "0"), (507, "0.2"), (387, "0.4"), (267, "0.6"), (147, "0.8"), (27, "1.0")) {
    draw.line(P(135, y), P(147, y), stroke: 1.0pt + ink)
    draw.content(P(118, y), anchor: "east", text(size: 11pt, fill: ink)[#s])
  }
  // 横轴刻度 0~30 世代
  for i in range(0, 7) {
    let x = 135 + i * (298 - 135)
    draw.line(P(x, 627), P(x, 615), stroke: 1.0pt + ink)
    draw.content(P(x, 660), anchor: "center", text(size: 11pt, fill: ink)[#(i * 5)])
  }

  // ---- 轴标题 ----
  draw.content(P(30, 330), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[$p(t)$]))
  draw.content(P(600, 718), anchor: "center", text(size: 12pt, fill: ink)[$t$（世代）])

  // ---- 平衡频率 p̂ 的水平点线 ----
  draw.line(P(135, 245.5), P(1100, 245.5), stroke: (paint: ink, thickness: 0.8pt, dash: (0.9pt, 1.8pt)))
  draw.content(P(88, 243), anchor: "east", text(size: 10pt, fill: ink)[$hat(p)$])

  // ---- 轨迹 p(t)：先快速上升后饱和（按原图取点）----
  let curve = (
    (135, 562.0), (140, 560.0), (160, 537.0), (180, 509.5), (200, 480.5), (230, 435.0),
    (260, 395.0), (290, 361.0), (320, 334.5), (350, 314.0), (380, 298.5), (410, 286.5),
    (440, 277.0), (470, 270.0), (500, 264.5), (530, 260.5), (560, 256.5), (600, 253.5),
    (640, 251.0), (680, 249.5), (720, 248.0), (760, 247.0), (800, 246.5), (850, 245.5),
    (900, 245.0), (950, 245.0), (1000, 244.5), (1050, 244.5), (1095, 244.5),
  )
  let pts = ()
  for (x, y) in sm(curve) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.3pt + ink)
})
