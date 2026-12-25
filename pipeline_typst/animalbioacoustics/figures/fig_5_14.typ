// 图 5.14 清晨温度剖面（a）、声线弯曲与声影区（b）以及风速剖面（c）
#set page(width: 14cm, height: 6.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 500
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = luma(120)
#let gl = luma(215)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(258, 30), anchor: "center", text(size: 16pt, fill: ink)[a.])
  draw.content(P(558, 30), anchor: "center", text(size: 16pt, fill: ink)[b.])
  draw.content(P(1008, 30), anchor: "center", text(size: 16pt, fill: ink)[c.])

  // ===== a) 温度剖面 (22..30 °C, 0..100 m) =====
  let ax0 = 150
  let ax1 = 384
  let ay0 = 70
  let ay1 = 428
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: white, stroke: 0.8pt + grey)
  let tx(t) = ax0 + (t - 22) / 8 * (ax1 - ax0)
  let ty(h) = ay1 - h / 100 * (ay1 - ay0)
  // 曲线：地面 ~27.6，随高度快速降到 23.4，之后几乎恒定
  let prof = ((27.6, 0), (26.5, 2), (25.2, 5), (24.4, 8), (23.8, 12), (23.5, 20), (23.35, 50), (23.3, 100))
  draw.line(..prof.map(((t, h)) => P(tx(t), ty(h))), stroke: 2.0pt + ink)
  // 轴刻度
  for t in (22, 24, 26, 28, 30) {
    draw.content(P(tx(t), ay1 + 18), anchor: "center", text(size: 12pt, fill: ink)[#t])
  }
  for h in (0, 20, 40, 60, 80, 100) {
    draw.line(P(ax0 - 5, ty(h)), P(ax0, ty(h)), stroke: 0.8pt + ink)
    draw.content(P(ax0 - 10, ty(h)), anchor: "east", text(size: 12pt, fill: ink)[#h])
  }
  draw.content(P((ax0 + ax1) / 2, ay1 + 44), anchor: "center", text(size: 14pt, fill: ink)[Temperature [°C]])
  draw.content(P(40, (ay0 + ay1) / 2), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[Height above ground [m]]))

  // ===== b) 声线弯曲（距离 0..1500 m，高度 0..100 m） =====
  let bx0 = 444
  let bx1 = 894
  let by0 = 64
  let by1 = 428
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 0.8pt + grey)
  let dx(d) = bx0 + d / 1500 * (bx1 - bx0)
  let hy(h) = by1 - h / 100 * (by1 - by0)
  // 声影区（灰色填充）
  let sh = ()
  for i in range(0, 81) {
    let d = i * 1500 / 80
    // 临界射线：h = 0.00007 * d^2 近似
    let h = 0.000062 * d * d
    sh.push(P(dx(d), hy(calc.min(100, h))))
  }
  sh.push(P(dx(1500), by1))
  sh.push(P(dx(0), by1))
  draw.line(..sh, close: true, fill: luma(135), stroke: none)
  // 源点
  draw.circle(P(dx(0), hy(0)), radius: 8 * u, fill: ink, stroke: none)
  // 几条向上弯曲的声线
  for (fac, col, dash) in ((0.000062, ink, none), (0.000039, ink, none), (0.000026, ink, none), (0.000016, ink, "dashed")) {
    let pts = ()
    for i in range(0, 81) {
      let d = i * 900 / 80
      let h = fac * d * d
      if h <= 100 { pts.push(P(dx(d), hy(h))) }
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.4pt, dash: if dash == none { none } else { (4pt, 4pt) }))
    // 箭头
    let end = pts.at(pts.len() - 1)
    draw.line(P(end.at(0) / u - 3, -end.at(1) / u), P(end.at(0) / u, -end.at(1) / u - 16), stroke: 1.4pt + col)
  }
  // "极限射线" 标注
  draw.line(P(dx(1050), hy(70)), P(dx(1180), hy(88)), stroke: 0.7pt + ink)
  draw.content(P(dx(1060), hy(72)), anchor: "west", text(size: 13pt, fill: ink)[极限射线])
  draw.content(P(dx(820), hy(16)), anchor: "center", text(size: 14pt, fill: ink)[影区])
  // 轴刻度
  for d in (0, 500, 1000, 1500) {
    draw.content(P(dx(d), by1 + 18), anchor: "center", text(size: 12pt, fill: ink)[#d])
  }
  for h in (0, 20, 40, 60, 80, 100) {
    draw.line(P(bx0 - 5, hy(h)), P(bx0, hy(h)), stroke: 0.8pt + ink)
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 44), anchor: "center", text(size: 14pt, fill: ink)[Distance from source [m]])

  // ===== c) 风速剖面 =====
  let cx0 = 950
  let cx1 = 1034
  let cy0 = 64
  let cy1 = 428
  draw.rect(P(cx0, cy0), P(cx1, cy1), fill: white, stroke: 0.8pt + grey)
  // 横向箭头（风廓线）：自右向左，速度随高度增加
  let wy(h) = cy1 - h / 100 * (cy1 - cy0)
  for i in range(0, 22) {
    let h = i * 100 / 21
    let y = wy(h)
    let v = 4.2 - 4.0 * calc.pow(h / 100, 1.4) + 0.25 * calc.sin(i * 1.7)
    let xend = cx1 - 8 - v / 4.5 * (cx1 - cx0 - 10)
    draw.line(P(cx1 - 8, y), P(xend, y), stroke: 0.8pt + ink)
    draw.line(..(P(xend, y), P(xend + 10, y - 5), P(xend + 10, y + 5)), close: true, fill: ink, stroke: none)
  }
  // 轴标签
  for (v, x) in ((4, cx1 - 8 - 4 / 4.5 * (cx1 - cx0 - 10)), (2, cx1 - 8 - 2 / 4.5 * (cx1 - cx0 - 10)), (0, cx1 - 8)) {
    draw.content(P(x, cy1 + 18), anchor: "center", text(size: 12pt, fill: ink)[#v])
  }
  draw.content(P((cx0 + cx1) / 2, cy1 + 44), anchor: "center", text(size: 14pt, fill: ink)[Wind velocity [m/s]])
})
