// =====================================================================
// 图 9.1 —— 连续三起（红色）或四起（青色）误报警告的概率
// 原图：figures/9.1.png（769×826 px，绘图区）
// 横轴：警告数量（5–30）；纵轴：概率（0.0–1.0）。
// 曲线标注假阳性率 0.2–0.5；左下角为图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 769
#set page(width: W*1cm, height: 830 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#d02020")
#let CY = rgb("#00c8e0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 2.1) * 43758.5453; v - calc.floor(v) }

// 概率模型：从 x=3 处为 1 开始按拉伸指数衰减，终点与图中读数一致
#let prob(x, endp, p) = {
  let q = 1.25
  let k = -calc.ln(endp) / calc.pow(30 - 3, q)
  calc.exp(-k * calc.pow(calc.max(x - 3, 0), q))
}
#let redEnd = ((0.2, 0.84), (0.3, 0.56), (0.4, 0.28), (0.5, 0.09))
#let cyEnd = ((0.2, 0.97), (0.3, 0.84), (0.4, 0.63), (0.5, 0.36))
#let curve(col, endp, yv) = {
  let prev = none
  for i in range(0, 241) {
    let x = 3 + 27 * i / 240
    let pt = P(3 + (x - 3) / 27 * 700, yv(prob(x, endp, 0)))
    if prev != none { draw.line(prev, pt, stroke: 1.8pt + col) }
    prev = pt
  }
}

#context canvas({
  draw.rect(P(0, 0), P(769, 830), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (68, 30, 750, 610)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  let X(x) = x0 + (x - 0) / 31 * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)
  for i in range(1, 7) {
    let xv = i * 5
    draw.line(P(X(xv), y1), P(X(xv), y1 - 7), stroke: 1pt + K)
    draw.content(P(X(xv), y1 + 22), [#xv], anchor: "center")
  }
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let v = i * 0.2
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 1pt + K)
    draw.content(P(x0 - 10, Y(v)), [#lab], anchor: "east")
  }
  draw.content(P(x0 + 340, y1 + 62), [警告数量], anchor: "center")
  draw.content(P(30, (y0 + y1) / 2), text(rotate(-90deg, reflow: true)[概率]), anchor: "center")
  for (p, e) in redEnd {
    let k = -calc.ln(e) / calc.pow(27, 1.25)
    let prev = none
    for i in range(0, 181) {
      let x = 30 * i / 180
      let pt = P(X(x), Y(calc.exp(-k * calc.pow(calc.max(x - 3, 0), 1.25))))
      if prev != none { draw.line(prev, pt, stroke: 1.8pt + RD) }
      prev = pt
    }
  }
  for (p, e) in cyEnd {
    let k = -calc.ln(e) / calc.pow(27, 1.25)
    let prev = none
    for i in range(0, 181) {
      let x = 30 * i / 180
      let pt = P(X(x), Y(calc.exp(-k * calc.pow(calc.max(x - 3, 0), 1.25))))
      if prev != none { draw.line(prev, pt, stroke: 1.8pt + CY) }
      prev = pt
    }
  }
  // 曲线上的假阳性率标注（红色在左，青色在右，避免相互碰撞）
  for (p, e) in redEnd {
    let lx = 14.5
    draw.content(P(X(lx), Y(prob(lx, e, p))), text(size: 9pt)[#p], anchor: "center")
  }
  for (p, e) in cyEnd {
    let lx = 19.5
    draw.content(P(X(lx), Y(prob(lx, e, p))), text(size: 9pt)[#p], anchor: "center")
  }
  // 图例（左下角，绘图区内）
  draw.rect(P(X(7.5), Y(0.175)), P(X(8.8), Y(0.135)), fill: RD, stroke: none)
  draw.content(P(X(9.4), Y(0.155)), [3 假阳性], anchor: "west")
  draw.rect(P(X(7.5), Y(0.095)), P(X(8.8), Y(0.055)), fill: CY, stroke: none)
  draw.content(P(X(9.4), Y(0.075)), [4 假阳性], anchor: "west")
})
