// =====================================================================
// 图 8.30 —— 10 名受试者对条形与球体大小比率的估计
// 原图：figures/8.30.png（749×1470 px）
// 上：条形（实际规模比 0–100 vs 估计规模比 0–100）；下：球体。
// 灰色对角线 y=x 表示估计值等于实际值；10 条彩色线为各受试者的拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 749
#let H = 1470
#let wcm = 11.0
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let GY = rgb("#b4b4b4")
#let cols = (
  rgb("#d00000"), rgb("#ff7a00"), rgb("#e8c000"), rgb("#66a800"), rgb("#00a080"),
  rgb("#00a8c8"), rgb("#0060d0"), rgb("#4444c0"), rgb("#a040b0"), rgb("#c00060"),
)
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 4.7) * 43758.5453; v - calc.floor(v) }

#let panel(tl, yb, y100, lab, below: false) = {
  let x0 = 130; let x1 = 705
  let X(v) = x0 + v / 100 * (x1 - x0)
  let Y(v) = yb - v / 100 * (yb - y100)
  draw.line(P(x0, y100 - 20), P(x0, yb), stroke: 1.6pt + K)
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.6pt + K)
  // y=x 灰色参考线
  draw.line(P(X(0), Y(0)), P(X(100), Y(100)), stroke: 2.0pt + GY)
  // 受试者拟合线与“+”散点
  for k in range(10) {
    let col = cols.at(k)
    let slope = if below { 0.52 + 0.040 * k } else { 0.64 + 0.045 * k }
    let inter = if below { 0.8 + 0.25 * k } else { 0.8 + 0.35 * k }
    let F(x) = calc.max(0, calc.min(100, slope * x + inter))
    draw.line(P(X(3), Y(F(3))), P(X(96), Y(F(96))), stroke: 1.7pt + col)
    for j in range(10) {
      let xx = 5 + 9.2 * j
      let noise = 18 * (rnd(k * 31 + j * 7 + 3) - 0.5)
      let yy = calc.max(0, calc.min(100, F(xx) + noise))
      draw.line(P(X(xx) - 5, Y(yy)), P(X(xx) + 5, Y(yy)), stroke: 1.3pt + col)
      draw.line(P(X(xx), Y(yy) - 5), P(X(xx), Y(yy) + 5), stroke: 1.3pt + col)
    }
  }
  // 坐标刻度
  for v in (0, 20, 40, 60, 80, 100) {
    draw.line(P(X(v), yb), P(X(v), yb + 10), stroke: 1.3pt + K)
    draw.content(P(X(v), yb + 30), text(size: 13pt)[#v], anchor: "center")
    draw.line(P(x0 - 10, Y(v)), P(x0, Y(v)), stroke: 1.3pt + K)
    draw.content(P(x0 - 16, Y(v)), text(size: 13pt)[#v], anchor: "east")
  }
  // 面板标题与轴标题
  draw.content(P(255, tl + 12), text(size: 16pt)[#lab], anchor: "center")
  draw.content(P(30, (yb + y100) / 2), text(size: 15pt, rotate(-90deg, reflow: true)[估计规模比]), anchor: "center")
  draw.content(P(34, (yb + y100) / 2), text(size: 15pt, rotate(-90deg, reflow: true)[估计规模比]), anchor: "center")
  draw.content(P(430, yb + 66), text(size: 15pt)[实际规模比], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(749, 1470), fill: white, stroke: none)
  panel(40, 690, 90, "条形")
  panel(715, 1315, 775, "球体", below: true)
})
