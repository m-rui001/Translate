// 图 9.12  Courant-Snyder 不变量：相空间 (x, dx/ds) 中的封闭椭圆与逐圈运动（点 1–7）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 10.38cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.8pt)
#let W = 886
#let H = 766
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 旋转椭圆参数方程（屏幕坐标，y 向下）
#let ell(t, cx: 445, cy: 370, a: 302, b: 92, th: -43deg) = {
  let x = cx + a * calc.cos(t) * calc.cos(th) - b * calc.sin(t) * calc.sin(th)
  let y = cy + a * calc.cos(t) * calc.sin(th) + b * calc.sin(t) * calc.cos(th)
  (x, y)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：x 横向、dx/ds 纵向
  draw.line(P(0, 362), P(886, 362), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(432, 766), P(432, 0), stroke: (paint: black, thickness: 0.9pt))
  draw.content(P(838, 392), anchor: "center", text(12pt)[$x$])
  draw.content(P(490, 32), anchor: "center", text(12pt)[$dif x / dif s$])
  draw.content(P(108, 78), anchor: "center", text(6.2pt)[T])
  // 相空间不变量椭圆
  let pts = ()
  for k in range(121) {
    let p = ell(k / 120 * 360deg)
    pts.push(P(p.at(0), p.at(1)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.9pt))
  // 逐圈标记点 1–7（沿椭圆分布的七个黑点）
  let dots = (
    (282, 15, [2]), (478, 18, [3]), (505, 20, [4]), (292, 16, [5]),
    (650, 64, [6]), (634, 88, [1]), (355, 26, [7]),
  )
  // 在椭圆上按给定参数角取点，编号文字放在点旁
  for (tdeg, labdx, labdy, lab) in ((38, 22, 6, [1]), (98, -34, 20, [2]), (146, 30, 30, [3]),
      (252, 28, 26, [4]), (198, -34, -28, [5]), (56, 28, -30, [6]), (218, 20, 30, [7])) {
    let p = ell(tdeg * 1deg)
    draw.circle(P(p.at(0), p.at(1)), radius: 4 * u, fill: black, stroke: none)
    draw.content(P(p.at(0) + labdx, p.at(1) + labdy), anchor: "center", text(13pt)[#lab])
  }
  // 椭圆右下段上的运动方向箭头（指向左下）
  let p1 = ell(72deg)
  let p2 = ell(82deg)
  draw.line(P(p2.at(0), p2.at(1)), P(p1.at(0), p1.at(1)), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.7))
  // 注释：CS invariant ε/π=constant，带折线箭头
  draw.content(P(586, 596), anchor: "center", text(13pt)[CS 不变量])
  draw.content(P(590, 640), anchor: "center", text(13pt)[$epsilon \/ pi =$ 常数])
  draw.line(P(578, 424), P(650, 478), P(610, 490), P(662, 528), stroke: (paint: black, thickness: 1pt))
  draw.line(P(662, 528), P(640, 532), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.7))
})
