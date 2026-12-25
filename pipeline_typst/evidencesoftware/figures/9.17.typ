// =====================================================================
// 图 9.17 —— normalmixEM 拟合 MPI_Allreduce 性能数据的混合模型
// 原图：figures/9.17.png（744×746 px）
// 灰色直方图 + 两条拟合峰：红色（左峰）、青色（右峰）。
// 横轴：时间（微秒，20–50）；纵轴：密度（0.00–0.14）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.8
#let u = W / 744
#set page(width: W*1cm, height: 746 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let GRY = rgb("#d0d0d0")
#let RD = rgb("#e01010")
#let CY = rgb("#10c8e0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 9.7) * 43758.5453; v - calc.floor(v) }

#let dens(x) = 0.135 * calc.exp(-calc.pow((x - 22) / 1.3, 2) / 2) + 0.048 * calc.exp(-calc.pow((x - 40) / 2.2, 2) / 2) + 0.105 * calc.exp(-calc.pow((x - 44) / 1.5, 2) / 2) + 0.025 * calc.exp(-calc.pow((x - 48.5) / 2.2, 2) / 2)

#context canvas({
  draw.rect(P(0, 0), P(744, 746), fill: white, stroke: none)
  let x0 = 112; let x1 = 700; let y0 = 30; let y1 = 655
  let X(v) = x0 + (v - 20) / 32 * (x1 - x0)
  let Y(v) = y1 - v / 0.15 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.5pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.5pt + K)
  // 直方图
  let nb = 36
  for b in range(0, nb) {
    let a = 20 + 32 * b / nb
    let c = 20 + 32 * (b + 1) / nb
    let hh = calc.min(0.138, dens((a + c) / 2) * (0.86 + 0.26 * rnd(b + 13)))
    draw.rect(P(X(a), Y(hh)), P(X(c), Y(0)), fill: GRY, stroke: 1.4pt + K)
  }
  // 拟合曲线（青色：左簇两峰；红色：右簇两峰）
  let cyanF(xv) = 0.135 * calc.exp(-calc.pow((xv - 22) / 1.3, 2) / 2) + 0.048 * calc.exp(-calc.pow((xv - 40) / 2.2, 2) / 2)
  let redF(xv) = 0.105 * calc.exp(-calc.pow((xv - 44) / 1.5, 2) / 2) + 0.025 * calc.exp(-calc.pow((xv - 48.5) / 2.2, 2) / 2)
  for (fn, col) in ((cyanF, CY), (redF, RD)) {
    let pts = ()
    for i in range(0, 161) {
      let xv = 20 + 32 * i / 160
      pts.push(P(X(xv), Y(fn(xv))))
    }
    for i in range(160) { draw.line(pts.at(i), pts.at(i + 1), stroke: 2.2pt + col) }
  }
  for v in (20, 30, 40, 50) {
    draw.line(P(X(v), y1), P(X(v), y1 + 8), stroke: 1.3pt + K)
    draw.content(P(X(v), y1 + 32), text(size: 12pt)[#v], anchor: "center")
  }
  for (v, lab) in ((0.0, "0.00"), (0.02, "0.02"), (0.04, "0.04"), (0.06, "0.06"), (0.08, "0.08"), (0.10, "0.10"), (0.12, "0.12"), (0.14, "0.14")) {
    draw.line(P(x0 - 8, Y(v)), P(x0, Y(v)), stroke: 1.3pt + K)
    draw.content(P(x0 - 14, Y(v)), text(size: 11pt)[#lab], anchor: "east")
  }
  draw.content(P(420, 712), text(size: 13pt)[时间（微秒）], anchor: "center")
  draw.content(P(24, 340), text(size: 13pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
})
