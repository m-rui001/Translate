// 图 11.1：个体学习（细实线）、社会学习（虚线）与群体平均（粗实线）适应度随社会学习频率的变化，ESS 为演化稳定策略
#set page(width: 9.41cm, height: 6.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1110
#let H = 780
#let u = 9.41 / W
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

#let draw-cv(cv, stroke) = {
  let pts = ()
  for (x, y) in sm(cv) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(157, 11), P(157, 659), stroke: 1.2pt + ink)
  draw.line(P(157, 659), P(1088, 659), stroke: 1.2pt + ink)

  // 纵轴刻度 0.95~1.20
  for (y, lab) in ((60, "1.20"), (180, "1.15"), (299, "1.10"), (419, "1.05"), (539, "1.00"), (655, "0.95")) {
    draw.line(P(157, y), P(169, y), stroke: 1.2pt + ink)
    draw.content(P(142, y), anchor: "east", text(size: 11pt, fill: ink)[#lab])
  }
  // 横轴刻度 0, 0.5, 1
  for (x, lab) in ((157, "0"), (622, "0.5"), (1087, "1")) {
    draw.line(P(x, 659), P(x, 646), stroke: 1.2pt + ink)
    draw.content(P(x, 690), anchor: "center", text(size: 11pt, fill: ink)[#lab])
  }

  // ---- 轴标题 ----
  draw.content(P(24, 360), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[适应度]))
  draw.content(P(618, 746), anchor: "center", text(size: 11pt, fill: ink)[社会学习频率])

  // ---- 曲线 1：个体学习（细实线，恒为 1.10）----
  draw.line(P(157, 298.5), P(1088, 298.5), stroke: 0.9pt + ink)

  // ---- 曲线 2：社会学习（虚线，先慢后快下降）----
  let c2 = ((157, 60.5), (200, 77.5), (240, 94.5), (280, 111.5), (320, 129.5), (360, 148), (400, 166), (440, 184.5), (480, 203.5), (520, 222.5), (560, 241.5), (600, 261.5), (640, 281.5), (680, 300), (720, 313.5), (760, 328.5), (800, 346.5), (840, 365.5), (880, 387), (920, 411), (960, 438), (1000, 467), (1040, 498), (1085, 532))
  draw-cv(c2, (paint: ink, thickness: 1.1pt, dash: (4pt, 2.6pt)))

  // ---- 曲线 3：群体平均（粗实线，先升后降，ESS 处与个体学习线相交）----
  let c3 = ((157, 298), (200, 288.5), (240, 280.5), (280, 274), (320, 269), (360, 265.5), (400, 264), (440, 264), (480, 265.5), (520, 269), (560, 274), (600, 281), (640, 290), (680, 300), (700, 310), (710, 317.5), (720, 323.5), (730, 327.5), (740, 334.5), (760, 345), (800, 367), (840, 389.5), (880, 412.5), (920, 435.5), (960, 459), (1000, 480), (1040, 504), (1085, 532))
  draw-cv(c3, 2.3pt + ink)

  // ---- ESS 竖直点线与标注 ----
  draw.line(P(674, 11), P(674, 659), stroke: (paint: ink, thickness: 0.8pt, dash: (0.9pt, 1.8pt)))
  draw.content(P(700, 614), anchor: "west", text(size: 11pt, fill: ink)[演化稳定策略])

  // 曲线编号标注
  draw.content(P(905, 255), anchor: "center", text(size: 11pt, fill: ink)[1])
  draw.content(P(222, 82), anchor: "center", text(size: 11pt, fill: ink)[2])

  // ---- 图例 ----
  draw.line(P(844, 52), P(911, 52), stroke: 1.0pt + ink)
  draw.content(P(930, 52), anchor: "west", text(size: 8.5pt, fill: ink)[个体学习])
  draw.line(P(844, 99), P(911, 99), stroke: (paint: ink, thickness: 1.1pt, dash: (4pt, 2.6pt)))
  draw.content(P(930, 99), anchor: "west", text(size: 8.5pt, fill: ink)[社会学习])
  draw.line(P(844, 148), P(911, 148), stroke: 2.3pt + ink)
  draw.content(P(930, 148), anchor: "west", text(size: 8.5pt, fill: ink)[群体平均])
})
