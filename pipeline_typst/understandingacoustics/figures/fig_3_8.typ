// =====================================================================
// 图 3.8 —— 三种边界条件下杆的振型示意（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_8.png（401×703 px）
//
// 竖直中心线 x=200 为参考轴：实线为 S 形振型，点线为双弯振型，虚线为直线；
// 底部有三个黑色圆点（质量/支承点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 401
#let H = 703
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// Catmull-Rom 样条折线
#let spline(pts, stroke-obj, n: 10) = {
  let path = ()
  let m = pts.len()
  for i in range(0, m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for k in range(0, n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let w0 = -0.5 * t3 + t2 - 0.5 * t
      let w1 = 1.5 * t3 - 2.5 * t2 + 1.0
      let w2 = -1.5 * t3 + 2.0 * t2 + 0.5 * t
      let w3 = 0.5 * t3 - 0.5 * t2
      path.push(P(
        w0 * p0.at(0) + w1 * p1.at(0) + w2 * p2.at(0) + w3 * p3.at(0),
        w0 * p0.at(1) + w1 * p1.at(1) + w2 * p2.at(1) + w3 * p3.at(1),
      ))
    }
  }
  path.push(P(pts.last().at(0), pts.last().at(1)))
  draw.line(..path, stroke: stroke-obj)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 中心参考线 ----------
  draw.line(P(200, 0), P(200, 665), stroke: (paint: ink, thickness: 1.1pt))

  // ---------- 实线：S 形振型 ----------
  let solid = ()
  for i in range(0, 121) {
    let y = i * 655 / 120
    let x = 200 + 188 * calc.sin(calc.pi * y / 660)
    solid.push(P(x, y))
  }
  draw.line(..solid, stroke: stroke(paint: ink, thickness: 1.8pt))

  // ---------- 点线：双弯振型 ----------
  let dotted = (
    (200, 0), (285, 60), (362, 132), (388, 192), (358, 252), (280, 312),
    (160, 390), (60, 440), (10, 480), (62, 540), (140, 600), (200, 660),
  )
  spline(dotted, (paint: ink, thickness: 1.6pt, dash: (2pt, 4pt)), n: 12)

  // ---------- 虚线：近直线 ----------
  draw.line(P(200, 0), P(381, 660), stroke: (paint: ink, thickness: 1.6pt, dash: (5pt, 4pt)))

  // ---------- 底部三个黑点 ----------
  draw.circle(P(172, 663), radius: 14 * u, fill: ink, stroke: none)
  draw.circle(P(210, 663), radius: 14 * u, fill: ink, stroke: none)
  draw.circle(P(379, 663), radius: 14 * u, fill: ink, stroke: none)
})
