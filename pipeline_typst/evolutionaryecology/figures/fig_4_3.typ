// 图 4.3：平均适合度 w̄ 随频率 p 变化，在 p̂ 处存在不连续跳跃
#set page(width: 8.52cm, height: 6.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 995
#let H = 781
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

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(135, 8), P(135, 659), stroke: 1.0pt + ink)
  draw.line(P(135, 659), P(973, 659), stroke: 1.0pt + ink)

  // 纵轴刻度 0.7~1.1
  for (y, s) in ((628, "0.7"), (481, "0.8"), (334, "0.9"), (187, "1.0"), (40, "1.1")) {
    draw.line(P(135, y), P(148, y), stroke: 1.0pt + ink)
    draw.content(P(121, y), anchor: "east", text(size: 11pt, fill: ink)[#s])
  }
  // 横轴刻度 0, p̂, 1
  for x in (135, 668, 973) { draw.line(P(x, 659), P(x, 647), stroke: 1.0pt + ink) }
  draw.content(P(148, 691), anchor: "center", text(size: 11pt, fill: ink)[0])
  draw.content(P(668, 691), anchor: "center", text(size: 11.5pt, fill: ink)[$hat(p)$])
  draw.content(P(973, 691), anchor: "center", text(size: 11pt, fill: ink)[1])

  // ---- 轴标题 ----
  draw.content(P(32, 330), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[$overline(w)$]))
  draw.content(P(552, 748), anchor: "center", text(size: 11pt, fill: ink)[$p$])

  // ---- p̂ 处竖直点线（跳跃处）----
  draw.line(P(668, 8), P(668, 659), stroke: (paint: ink, thickness: 0.8pt, dash: (0.9pt, 1.8pt)))

  // ---- 曲线左支：p < p̂ 时 w̄ 上升并越出上边界 ----
  let left = (
    (138, 618.0), (140, 616.0), (160, 568.0), (180, 522.0), (200, 478.0), (220, 435.5),
    (240, 395.5), (260, 357.0), (280, 320.0), (300, 285.5), (320, 252.5), (340, 221.5),
    (360, 192.0), (380, 164.5), (400, 139.0), (420, 115.0), (440, 93.5), (460, 73.5),
    (480, 55.0), (500, 38.5), (520, 24.0), (526, 20.0),
  )
  let pts1 = ()
  for (x, y) in sm(((135, 628.0),) + left) { pts1.push(P(x, y)) }
  draw.line(..pts1, stroke: 1.2pt + ink)

  // ---- 曲线右支：自上边界进入并下降至 p=1 ----
  let right = (
    (795, 12.5), (799, 14.0), (810, 21.0), (820, 27.5), (830, 35.0), (840, 42.5),
    (860, 59.5), (880, 78.5), (900, 98.5), (920, 121.0), (940, 145.0), (960, 171.5),
    (970, 185.0), (975, 192.0),
  )
  let pts2 = ()
  for (x, y) in sm(right) { pts2.push(P(x, y)) }
  draw.line(..pts2, stroke: 1.2pt + ink)
})
