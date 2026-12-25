// =====================================================================
// 图 p259_0 —— 三次函数的切线：(1) 左侧切线，(2) 极大值水平切线，(3) 右侧切线
// 原图：figures/fig_p259_0.png（269 × 224 px）
// 说明：曲线取 f(x) = 0.8x³ − 1.1x + 0.08（极大值在 x≈−0.68，极小值在 x≈0.68）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let H = 224 / 269 * W
#let u = W / 269
#let P(x, y) = (x * u, -y * u)

#let f(x) = 0.8 * x * x * x - 1.1 * x + 0.08
#let fp(x) = 2.4 * x * x - 1.1

#context canvas({
  draw.rect(P(0, 0), P(269, 224), fill: white, stroke: none)
  let cx = 146
  let cy = 112
  let s = 46

  // 坐标轴
  draw.line(P(30, cy), P(260, cy), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(cx, 216), P(cx, 6), stroke: 0.65pt, mark: (end: "stealth", fill: black, scale: 0.55))
  // 刻度
  for k in (-2, -1, 1, 2) {
    draw.line(P(cx + k * s, cy - 2), P(cx + k * s, cy + 2), stroke: 0.45pt)
    draw.content(P(cx + k * s, cy + 10), text(size: 5.2pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })], anchor: "center")
    draw.line(P(cx - 2, cy - k * s), P(cx + 2, cy - k * s), stroke: 0.45pt)
    draw.content(P(cx - 8, cy - k * s), text(size: 5.2pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })], anchor: "east")
  }

  // 函数曲线
  let pts = ()
  for i in range(181) {
    let x = -1.5 + 3.0 * i / 180
    let y = f(x)
    if y > -2.3 and y < 2.35 {
      pts.push(P(cx + x * s, cy - y * s))
    }
  }
  draw.line(..pts, stroke: 0.8pt)

  let red = rgb("#c0392b")
  // (1) 左侧切线（x = -1.05）
  let xa = -1.05
  let ya = f(xa)
  let ka = fp(xa)
  draw.line(P(cx + (xa - 0.20) * s, cy - (ya - 0.20 * ka) * s), P(cx + (xa + 0.18) * s, cy - (ya + 0.18 * ka) * s), stroke: 0.7pt + red)
  // (2) 极大值水平切线
  let xm = -0.677
  let ym = f(xm)
  draw.line(P(cx - 1.45 * s, cy - ym * s), P(cx + 0.42 * s, cy - ym * s), stroke: 0.7pt + red)
  // (3) 右侧切线（x = 0.55）
  let xb = 0.55
  let yb = f(xb)
  let kb = fp(xb)
  draw.line(P(cx + (xb - 0.42) * s, cy - (yb - 0.42 * kb) * s), P(cx + (xb + 0.42) * s, cy - (yb + 0.42 * kb) * s), stroke: 0.7pt + red)

  // 编号标注
  draw.content(P(cx - 1.50 * s, cy - ym * s - 16), text(size: 6.5pt)[(1)], anchor: "center")
  draw.content(P(cx - 0.68 * s, cy - ym * s - 14), text(size: 6.5pt)[(2)], anchor: "center")
  draw.content(P(cx + 1.0 * s, cy - 0.05 * s), text(size: 6.5pt)[(3)], anchor: "center")
})
