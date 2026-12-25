// 图 3.5：Ridge 回归 MSE 与 OLS MSE 对比
#import "../fig_common.typ": *
#let W = 922
#let H = 364
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框 x 107..918，y 24..258；x MSE Ridge 300..1300，y MSE OLS 500..2500
  draw.line(P(107, 24), P(918, 24), P(918, 258), P(107, 258), close: true, stroke: (paint: black, thickness: 0.7pt))
  let xm(v) = 107 + (v - 275) / (1315 - 275) * (918 - 107)
  let ym(v) = 258 - (v - 400) / (2600 - 400) * (258 - 24)
  for (v, y) in ((500, 248), (1500, 137), (2500, 26)) {
    draw.line(P(107, y), P(95, y), stroke: 0.6pt)
    draw.content(P(72, y), text(font: sans-font, size: 9pt, rotate(-90deg, reflow: true, str(v))), anchor: "center", padding: 0pt)
  }
  for x in (400, 600, 800, 1000, 1200) {
    draw.line(P(xm(x), 258), P(xm(x), 270), stroke: 0.6pt)
    draw.content(P(xm(x), 292), text(font: sans-font, size: 9pt, str(x)), anchor: "center", padding: 0pt)
  }
  draw.content(P(510, 332), text(font: sans-font, size: 10pt, "岭回归 MSE"), anchor: "center", padding: 0pt)
  draw.content(P(24, 140), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, "OLS MSE")), anchor: "center", padding: 0pt)
  // 回归直线
  draw.line(P(xm(320), ym(530)), P(xm(1300), ym(1360)), stroke: (paint: black, thickness: 0.7pt))
  // 散点：绿色（Ridge 优于 OLS 的大多数点）与红色（差于）
  let a = gauss(301, 95, scale: 1.0, mean: 0.0)
  let b = gauss(302, 95, scale: 1.0, mean: 0.0)
  let xr = range(95).map(i => 480 + 150 * (a.at(i) + 0.1 * b.at(i)))
  let yr = range(95).map(i => 500 + 0.72 * (xr.at(i) - 400) + 130 * b.at(i) + 350 * calc.max(0, a.at(i) - 0.6))
  for i in range(95) {
    let isred = i < 18
    let px = xm(calc.max(300, calc.min(1300, xr.at(i))))
    let py = ym(calc.max(430, calc.min(2500, yr.at(i))))
    if px > 110 and px < 915 and py > 27 and py < 255 {
      draw.circle(P(px, py), radius: 2.1 * u, fill: none, stroke: (paint: if isred { rgb("#e04040") } else { rgb("#3aa63a") }, thickness: 0.7pt))
    }
  }
  // 少数离群点
  for (px, py) in ((360, 2500), (640, 2050), (690, 1630), (770, 1540), (840, 1470), (960, 1450), (1280, 2150), (1170, 1000)) {
    draw.circle(P(xm(px), ym(py)), radius: 2.1 * u, fill: none, stroke: (paint: rgb("#3aa63a"), thickness: 0.7pt))
  }
})
