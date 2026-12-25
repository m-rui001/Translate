// 图 13.1：后代适应度 s(x) 随生物量 x 的函数曲线，标出母亲、全同胞、半同胞的位置及箭头标注
#set page(width: 9.11cm, height: 6.88cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1154
#let H = 872
#let u = 9.11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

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

// 五角星（实心）
#let star(cx, cy, r) = {
  let pts = ()
  for i in range(10) {
    let ang = -calc.pi / 2 + i * calc.pi / 5
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    pts.push(P(cx + rr * calc.cos(ang), cy + rr * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: white, stroke: 1.2pt + ink)
}

// 细箭头（直线 + 小三角头，指向目标点）
#let arrow(x0, y0, x1, y1) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let vx = dx / L
  let vy = dy / L
  draw.line(P(x0, y0), P(x1 - vx * 14, y1 - vy * 14), stroke: 0.9pt + ink)
  let px = -vy
  let py = vx
  let hx = x1 - vx * 26
  let hy = y1 - vy * 26
  draw.line(..(P(x1, y1), P(hx + px * 8, hy + py * 8), P(hx - px * 8, hy - py * 8)), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(73, 11), P(73, 750), stroke: 1.3pt + ink)
  draw.line(P(73, 750), P(1143, 750), stroke: 1.3pt + ink)
  // 横轴刻度 1,2,3,4
  for (x, lab) in ((78, "1"), (402, "2"), (726, "3"), (1042, "4")) {
    draw.line(P(x, 750), P(x, 737), stroke: 1.3pt + ink)
    draw.content(P(x, 783), anchor: "center", text(size: 13pt, fill: ink)[#lab])
  }
  draw.content(P(608, 843), anchor: "center", text(size: 12pt, fill: ink)[$x$])
  draw.content(P(32, 380), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[后代适应度 $s(x)$]))

  // ---- 递减边际收益曲线 s(x)（凹向下）----
  let cv = ((76, 748), (80, 734.5), (110, 679), (140, 628.5), (170, 582.5), (230, 502), (290, 435.5), (350, 380), (410, 334), (470, 296), (530, 268), (590, 238), (650, 216), (710, 193), (770, 182), (830, 170), (890, 158), (950, 148), (1010, 143), (1070, 137), (1110, 133.5), (1120, 131))
  let pts = ()
  for (x, y) in sm(cv) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: 1.0pt + ink)

  // ---- 母亲（实心圆）与全同胞（空心圆）----
  draw.circle(P(437, 318), radius: 12 * u, fill: ink, stroke: none)
  draw.circle(P(459, 306), radius: 12 * u, fill: white, stroke: 1.1pt + ink)
  // 全同胞（空心圆）+ 半同胞（星号）：m = 5
  draw.circle(P(545, 258), radius: 12 * u, fill: white, stroke: 1.1pt + ink)
  star(560, 254, 16)
  // m = 2 处的空心圆与星号
  draw.circle(P(692, 201), radius: 12 * u, fill: white, stroke: 1.1pt + ink)
  star(748, 186, 16)
  // 自身（星号）
  star(972, 138, 16)

  // ---- 箭头与文字标注 ----
  arrow(249, 255, 428, 308)
  draw.content(P(205, 233), anchor: "center", text(size: 10pt, fill: ink)[母亲])
  arrow(310, 196, 539, 251)
  draw.content(P(249, 178), anchor: "center", text(size: 10pt, fill: ink)[$m = 5$])
  arrow(650, 88, 742, 176)
  draw.content(P(616, 68), anchor: "center", text(size: 10pt, fill: ink)[$m = 2$])
  arrow(925, 118, 956, 136)
  draw.content(P(866, 100), anchor: "center", text(size: 10pt, fill: ink)[自身])

  // ---- 图例（右下角）----
  draw.circle(P(847, 623), radius: 11 * u, fill: ink, stroke: none)
  draw.content(P(885, 623), anchor: "west", text(size: 8.5pt, fill: ink)[母亲（实心圆）])
  draw.circle(P(847, 668), radius: 11 * u, fill: white, stroke: 1.1pt + ink)
  draw.content(P(878, 668), anchor: "west", text(size: 8.5pt, fill: ink)[全同胞（空心圆）])
  star(847, 714, 15)
  draw.content(P(885, 714), anchor: "west", text(size: 8.5pt, fill: ink)[半同胞（星号）])
})
