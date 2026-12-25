// 图 4.1：等位基因频率单代变化 Δp 与频率 p 的关系；p̂ 为稳定平衡点
#set page(width: 8.52cm, height: 6.59cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1009
#let H = 780
#let u = 8.52 / W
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
#let gray = luma(90)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(173, 10), P(173, 659), stroke: 1.0pt + ink)
  draw.line(P(173, 659), P(990, 659), stroke: 1.0pt + ink)

  // 纵轴刻度（Δp 由 -0.02 至 0.08，步长 0.02）
  for (y, s) in ((68, "0.08"), (181, "0.06"), (293, "0.04"), (406, "0.02"), (518, "0.00"), (631, "-0.02")) {
    draw.line(P(173, y), P(186, y), stroke: 1.0pt + ink)
    draw.content(P(163, y), anchor: "east", text(size: 9pt, fill: ink)[#s])
  }
  // 横轴刻度
  draw.line(P(173, 659), P(173, 646), stroke: 1.0pt + ink)
  draw.line(P(990, 659), P(990, 646), stroke: 1.0pt + ink)
  draw.content(P(173, 688), anchor: "center", text(size: 9.5pt, fill: ink)[0])
  draw.content(P(986, 688), anchor: "center", text(size: 9.5pt, fill: ink)[1])

  // ---- 轴标题 ----
  draw.content(P(32, 300), anchor: "center", text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[$Delta p$]))
  draw.content(P(580, 748), anchor: "center", text(size: 10.5pt, fill: ink)[$p$])

  // ---- Δp = 0 基准线（灰色实线）----
  draw.line(P(173, 518), P(990, 518), stroke: 0.9pt + gray)

  // 平衡点 p̂ 的竖直点线
  draw.line(P(691, 10), P(691, 518), stroke: (paint: ink, thickness: 0.8pt, dash: (0.9pt, 1.8pt)))
  draw.content(P(680, 620), anchor: "center", text(size: 11pt, fill: ink)[$hat(p)$])

  // ---- 曲线 Δp(p)：自 (0,0) 上升，越过 p̂ 为负，在 p=1 再回到 0（按原图取点）----
  let curve = (
    (173, 518.0), (180, 469.0), (192, 397.5), (198, 366.0), (204, 335.5), (210, 307.5),
    (216, 282.0), (222, 258.0), (228, 235.5), (234, 215.0), (240, 196.0), (246, 179.0),
    (252, 162.5), (258, 148.0), (264, 134.5), (270, 122.5), (276, 111.5), (282, 101.5),
    (288, 93.0), (294, 85.0), (300, 78.5), (312, 67.5), (324, 60.0), (336, 56.0),
    (348, 54.5), (360, 55.5), (372, 59.0), (384, 65.0), (396, 72.5), (408, 81.5),
    (420, 92.5), (432, 105.0), (444, 119.0), (456, 134.0), (468, 150.0), (480, 166.5),
    (492, 184.5), (504, 203.0), (516, 222.0), (528, 242.0), (540, 262.0), (552, 282.5),
    (564, 303.0), (576, 324.0), (588, 345.0), (600, 366.0), (612, 387.0), (624, 408.0),
    (636, 428.5), (648, 449.0), (660, 469.0), (672, 488.5), (684, 507.5), (696, 521.0),
    (708, 543.5), (720, 561.0), (732, 577.0), (744, 592.0), (756, 606.5), (768, 619.5),
    (780, 631.5), (792, 642.0), (804, 651.0), (816, 657.0), (830, 660.0), (860, 660.0),
    (890, 658.5), (900, 658.0), (910, 650.5), (920, 641.0), (930, 629.0), (940, 615.5),
    (950, 599.0), (960, 580.5), (970, 559.0), (975, 547.0), (984, 520.0), (990, 518.0),
  )
  let pts = ()
  for (x, y) in sm(curve) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.2pt + ink)

  // ---- 三个零点上的实心点 ----
  draw.circle(P(173, 518), radius: 7 * u, fill: ink, stroke: none)
  draw.circle(P(691, 518), radius: 7 * u, fill: ink, stroke: none)
  draw.circle(P(986, 518), radius: 7 * u, fill: ink, stroke: none)
})
