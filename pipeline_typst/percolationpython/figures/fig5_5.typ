// 图 5.5：双对数坐标下 g(r;p) 随距离 r 的衰减（p = 0.57, 0.58, 0.59）及幂律参考线 r^-η
// 原图 1238×809 px；三条曲线在各自的关联长度处陡降。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1238
#let H = 809
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

// 坐标框：x 10^-0.27…10^3.06，y 10^-6.3…10^0.39
#let bx0 = 145
#let bx1 = 1215
#let by0 = 14
#let by1 = 708
#let X(r) = 106 + 360 * calc.log(r, base: 10)
#let Y(g) = 52 - 104.5 * calc.log(g, base: 10)

#let blue = rgb("#1f77b4")
#let orange = rgb("#ff7f0e")
#let green = rgb("#2ca02c")
#let red = rgb("#d62728")
#let eta = 0.21

// 三条曲线：幂律 × 关联长度指数衰减 × 有限尺寸截断
#let gfun(r, xi, xc) = {
  0.95 * calc.pow(r, -eta) * calc.exp(-calc.pow(r / xi, 0.8)) / (1 + calc.pow(r / xc, 26))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标框与刻度 ----
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 1.1pt + black)
  for e in range(1, 4) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let r = m * calc.pow(10, e)
      let xx = X(r)
      if xx > bx0 and xx < bx1 {
        let len = if m == 1 { 11 } else { 5 }
        draw.line(P(xx, by1), P(xx, by1 - len), stroke: 0.8pt + black)
        draw.line(P(xx, by0), P(xx, by0 + len), stroke: 0.8pt + black)
        if m == 1 {
          draw.content(P(xx, by1 + 32), text(size: 9pt)[10#super[#e]])
        }
      }
    }
  }
  for e in range(-6, 1) {
    let g = calc.pow(10, e)
    let yy = Y(g)
    draw.line(P(bx0, yy), P(bx0 + 11, yy), stroke: 0.8pt + black)
    draw.line(P(bx1, yy), P(bx1 - 11, yy), stroke: 0.8pt + black)
    draw.content(P(bx0 - 12, yy - 10), text(size: 9pt)[10#super[#e]])
  }
  draw.content(P(680, by1 + 66), text(size: 11pt, style: "italic")[r])
  draw.content(P(52, 360), text(size: 11pt, rotate(-90deg, reflow: true)[g(r; p)]))

  // ---- 三条数据曲线（散点，对数等距取样） ----
  let specs = ((58, 292, blue), (108, 472, orange), (165, 562, green))
  for (si, (xi, xc, col)) in specs.enumerate() {
    for k in range(0, 95) {
      let r = 1.8 * calc.pow(1.06, k)
      if r > xc * 1.30 { break }
      let g = gfun(r, xi, xc)
      if g < 1.2e-6 { break }
      draw.circle(P(X(r), Y(g)), radius: 4.3 * u, fill: col, stroke: none)
    }
  }
  // ---- 红色点线参考幂律 r^-η ----
  let pts = ()
  for k in range(0, 80) {
    let r = 1.9 * calc.pow(1.08, k)
    if r > 950 { break }
    let g = 0.86 * calc.pow(r / 1.9, -eta)
    pts.push(P(X(r), Y(g)))
  }
  draw.line(..pts, stroke: (paint: red, thickness: 2.2pt, dash: "dotted"))

  // ---- 图例（左下角） ----
  draw.rect(P(155, 448), P(440, 692), fill: white, stroke: rgb("#cccccc") + 1pt, radius: 5pt)
  let rows = ((blue, [p = 0.57]), (orange, [p = 0.58]), (green, [p = 0.59]))
  for (i, (col, lab)) in rows.enumerate() {
    let yy = 482 + i * 48
    draw.circle(P(198, yy), radius: 5.5 * u, fill: col, stroke: none)
    draw.content(P(232, yy - 10), anchor: "start", text(size: 9pt, style: "italic")[#lab])
  }
  // 参考线图例项
  draw.line(P(186, 632), P(262, 632), stroke: (paint: red, thickness: 2.2pt, dash: "dotted"))
  draw.content(P(280, 621), anchor: "start", text(size: 9pt, style: "italic")[r#super[-η]])
})
