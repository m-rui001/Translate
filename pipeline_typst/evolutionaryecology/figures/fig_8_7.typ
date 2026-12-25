// 图 8.7：雌雄适合度 w_m（蓝实线）与 w_f（红虚线）随 p_m 变化及交点
#set page(width: 8.23cm, height: 6.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 867
#let H = 710
#let u = 8.23 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#1f4e79")
#let red = rgb("#b03a2e")

// Catmull-Rom 样条：把稀疏控制点插值为平滑折线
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

// 双线箭头（两条平行横线 + 空心 V 形箭头）
#let darrow(x0, x1, y, dir) = {
  let tip = if dir < 0 { x0 } else { x1 }
  let tail = if dir < 0 { x1 } else { x0 }
  // 两条平行杆线
  draw.line(P(tail, y - 5.5), P(tip - dir * 4, y - 5.5), stroke: 1.3pt + ink)
  draw.line(P(tail, y + 5.5), P(tip - dir * 4, y + 5.5), stroke: 1.3pt + ink)
  // V 形箭头（两条斜线）
  draw.line(P(tip, y), P(tip - dir * 8, y - 13), stroke: 1.3pt + ink)
  draw.line(P(tip, y), P(tip - dir * 8, y + 13), stroke: 1.3pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(38, 25), P(38, 590), stroke: 1.2pt + ink)
  draw.line(P(38, 590), P(832, 590), stroke: 1.2pt + ink)
  for x in (38, 434, 829) { draw.line(P(x, 590), P(x, 577), stroke: 1.2pt + ink) }

  // ---- 雌性适合度 w_m（蓝实线，随 p_m 下降）----
  let wm = (
    (195, 45.0), (204, 69.5), (212, 93.5), (220, 115.0), (228, 135.5), (236, 153.5),
    (244, 170.5), (252, 185.5), (275, 225.0), (295, 253.0), (315, 277.0), (335, 298.5),
    (355, 316.5), (375, 332.5), (395, 347.0), (415, 360.0), (435, 371.0), (455, 382.0),
    (475, 391.0), (495, 400.0), (515, 408.0), (535, 415.0), (555, 422.0), (575, 428.0),
    (595, 434.0), (615, 439.0), (635, 444.0), (655, 449.0), (672, 452.5),
  )
  let p1 = ()
  for (x, y) in sm(wm) { p1.push(P(x, y)) }
  draw.line(..p1, stroke: 1.5pt + blue)

  // ---- 雄性适合度 w_f（红虚线，随 p_m 上升）----
  let wf = (
    (195, 451.0), (204, 450.0), (212, 448.5), (220, 446.5), (228, 445.0), (236, 444.0),
    (244, 440.5), (252, 439.0), (275, 432.5), (295, 427.0), (315, 420.5), (335, 414.0),
    (355, 406.0), (375, 398.5), (395, 389.0), (415, 380.0), (435, 371.0), (455, 357.5),
    (475, 344.5), (495, 329.5), (515, 313.5), (535, 294.5), (555, 275.0), (575, 248.0),
    (595, 219.5), (615, 184.5), (630, 156.0), (636, 140.5), (642, 122.0), (648, 112.5),
    (654, 94.0), (660, 73.5), (666, 53.0), (672, 44.0),
  )
  let p2 = ()
  for (x, y) in sm(wf) { p2.push(P(x, y)) }
  draw.line(..p2, stroke: (paint: red, thickness: 1.5pt, dash: (5pt, 3pt)))

  // 交点实心点
  draw.circle(P(434, 371), radius: 9 * u, fill: ink, stroke: none)

  // ---- 选择方向箭头 ----
  darrow(230, 266, 195.5, -1)
  darrow(602, 637, 195.5, 1)

  // ---- 标注 ----
  draw.content(P(275, 100), anchor: "center", text(size: 11.5pt, fill: blue)[$w_m$])
  draw.content(P(595, 95), anchor: "center", text(size: 11.5pt, fill: red)[$w_f$])

  draw.content(P(38, 611), anchor: "center", text(size: 12.5pt, fill: ink)[0.0])
  draw.content(P(430, 611), anchor: "center", text(size: 12.5pt, fill: ink)[0.5])
  draw.content(P(830, 611), anchor: "center", text(size: 12.5pt, fill: ink)[1.0])
  draw.content(P(432, 690), anchor: "center", text(size: 12.5pt, fill: ink)[$p_m$])
})
