// 图 3.7：100 次划分下 Ridge 与 Lasso 的 MSE 对比
#import "../fig_common.typ": *
#let W = 922
#let H = 595
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 153..917，y 3..464；x 0..300，y 0..1200
  draw.line(P(153, 3), P(917, 3), P(917, 464), P(153, 464), close: true, stroke: (paint: black, thickness: 0.7pt))
  let xm(v) = 153 + v / 315 * (917 - 153)
  let ym(v) = 464 - v / 1220 * (464 - 3)
  for (v, y) in ((0, 462), (200, 387), (400, 311), (600, 236), (800, 160), (1000, 85)) {
    draw.line(P(153, y), P(141, y), stroke: 0.6pt)
    draw.content(P(115, y), text(font: sans-font, size: 9pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  for v in (0, 50, 100, 150, 200, 250, 300) {
    draw.line(P(xm(v), 464), P(xm(v), 476), stroke: 0.6pt)
    draw.content(P(xm(v), 497), text(font: sans-font, size: 9pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P(535, 562), text(font: sans-font, size: 11pt, "岭回归 MSE"), anchor: "center", padding: 0pt)
  draw.content(P(32, 230), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, "Lasso 回归 MSE")), anchor: "center", padding: 0pt)
  // 回归线 y ≈ 0.6 + 1.13x
  draw.line(P(xm(-10), ym(-10)), P(xm(320), ym(340)), stroke: (paint: black, thickness: 0.8pt))
  // 散点：沿直线的绿色/红色空心圆，部分离群
  let a = gauss(404, 100, scale: 1.0)
  let b = gauss(405, 100, scale: 1.0)
  let xr = range(100).map(i => 30 + 190 * ((a.at(i) + 2) / 4) + if i < 8 { 60 * b.at(i) } else { 0 })
  let yr = range(100).map(i => 0.6 + 1.13 * xr.at(i) + (25 + 0.06 * xr.at(i)) * b.at(i))
  for i in range(100) {
    let isred = i < 24
    let px = xm(calc.max(0, calc.min(310, xr.at(i))))
    let py = ym(calc.max(0, calc.min(1200, yr.at(i))))
    if py < 458 {
      draw.circle(P(px, py), radius: 2.2 * u, fill: none, stroke: (paint: if isred { rgb("#e04040") } else { rgb("#3aa63a") }, thickness: 0.7pt))
    }
  }
  for (px, py) in ((102, 480), (130, 820), (160, 330), (272, 350), (280, 330), (265, 320), (100, 1040), (120, 1180), (182, 1180), (42, 80)) {
    draw.circle(P(xm(px), ym(py)), radius: 2.2 * u, fill: none, stroke: (paint: rgb("#3aa63a"), thickness: 0.7pt))
  }
})
