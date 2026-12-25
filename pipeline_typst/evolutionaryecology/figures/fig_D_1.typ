// 图 D.1：原函数 f(x)（实线）与近似函数 f̃(x)（虚线）在面板 A、B 中的比较
#set page(width: 12.05cm, height: 5.16cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1627
#let H = 697
#let u = 12.05 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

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

#let draw-curve(cv, stroke) = {
  let pts = ()
  for (x, y) in sm(cv) { pts.push(P(x, y)) }
  draw.line(..pts, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 A =================
  draw.line(P(170, 65), P(170, 583), stroke: 1.1pt + ink)
  draw.line(P(170, 583), P(809, 583), stroke: 1.1pt + ink)
  // 纵轴刻度 0.845, 0.840, 0.835
  for (y, s) in ((109, "0.845"), (324, "0.840"), (538, "0.835")) {
    draw.line(P(170, y), P(158, y), stroke: 1.1pt + ink)
    draw.content(P(155, y), anchor: "east", text(size: 8.5pt, fill: ink)[#s])
  }
  // 横轴刻度 0.98, 1.00, 1.02
  for (x, s) in ((276, "0.98"), (488, "1.00"), (701, "1.02")) {
    draw.line(P(x, 583), P(x, 571), stroke: 1.1pt + ink)
    draw.content(P(x, 610), anchor: "center", text(size: 8.5pt, fill: ink)[#s])
  }
  // 曲线：f(x) 实线与 f̃(x) 虚线（两线在中部几乎重合）
  let fa = ((170, 565.0), (176, 561.0), (200, 541.5), (250, 500.5), (300, 461.5), (350, 426.0), (400, 392.0), (450, 352.0), (500, 316.0), (550, 284.0), (600, 248.5), (650, 217.0), (700, 188.5), (750, 159.5), (805, 129.0))
  let fa2 = ((170, 542.0), (176, 539.0), (200, 522.0), (250, 488.0), (300, 453.5), (350, 420.0), (400, 386.0), (450, 348.0), (500, 313.0), (550, 280.0), (600, 244.0), (650, 214.0), (700, 178.5), (750, 144.0), (805, 107.0))
  draw-curve(fa, 1.5pt + ink)
  draw-curve(fa2, (paint: ink, thickness: 1.3pt, dash: (2.6pt, 1.8pt)))
  // 标注
  draw.content(P(246, 190), anchor: "center", text(size: 9pt, fill: ink)[$tilde(f)(x)$])
  draw.content(P(406, 468), anchor: "center", text(size: 9pt, fill: ink)[$f(x)$])
  draw.content(P(29, 350), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[$f(x)$]))
  draw.content(P(489, 25), anchor: "center", text(size: 9.5pt, fill: ink)[面板 A])
  draw.content(P(477, 668), anchor: "center", text(size: 10pt, fill: ink)[$x$])

  // ================= 面板 B =================
  draw.line(P(978, 66), P(978, 583), stroke: 1.1pt + ink)
  draw.line(P(978, 583), P(1617, 583), stroke: 1.1pt + ink)
  // 纵轴刻度 1.0, 0.5, 0.0, -0.5
  for (y, s) in ((116, "1.0"), (238, "0.5"), (361, "0.0"), (484, "-0.5")) {
    draw.line(P(978, y), P(990, y), stroke: 1.1pt + ink)
    draw.content(P(963, y), anchor: "east", text(size: 8.5pt, fill: ink)[#s])
  }
  // 横轴刻度 0.5, 1.0, 1.5, 2.0
  for (x, s) in ((1010, "0.5"), (1170, "1.0"), (1329, "1.5"), (1488, "2.0")) {
    draw.line(P(x, 583), P(x, 571), stroke: 1.1pt + ink)
    draw.content(P(x, 610), anchor: "center", text(size: 8.5pt, fill: ink)[#s])
  }
  // 曲线：f(x) 为上凸抛物线（实线）；f̃(x) 为近直线（虚线）
  let fb = ((982, 232.0), (1000, 218.0), (1050, 192.0), (1100, 170.0), (1150, 157.0), (1200, 151.5), (1250, 153.0), (1300, 162.0), (1350, 178.0), (1400, 201.5), (1450, 232.5), (1500, 270.0), (1550, 315.0), (1600, 367.5), (1617, 385.0))
  let fb2 = ((978, 180.0), (982, 178.5), (1000, 175.5), (1050, 169.5), (1100, 163.5), (1150, 157.5), (1200, 151.0), (1250, 143.5), (1300, 135.0), (1400, 124.5), (1450, 117.5), (1550, 104.5), (1600, 97.5), (1617, 95.5))
  draw-curve(fb, 1.5pt + ink)
  draw-curve(fb2, (paint: ink, thickness: 1.3pt, dash: (2.6pt, 1.8pt)))
  // 标注
  draw.content(P(1036, 128), anchor: "center", text(size: 9pt, fill: ink)[$tilde(f)(x)$])
  draw.content(P(1360, 190), anchor: "center", text(size: 9pt, fill: ink)[$f(x)$])
  draw.content(P(863, 320), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[$f(x)$]))
  draw.content(P(1296, 25), anchor: "center", text(size: 9.5pt, fill: ink)[面板 B])
  draw.content(P(1290, 668), anchor: "center", text(size: 10pt, fill: ink)[$x$])
})
