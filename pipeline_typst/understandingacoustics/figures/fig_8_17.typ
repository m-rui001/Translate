// =====================================================================
// 图 8.17 —— 共振器体积缩减 ΔV₁ 与 [c²A/4π²]T₁² 的线性关系
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_17.png（677×466 px）
// 拟合：[c²A/4π²]T₁² = −6.442E−02 ΔV₁ + 3.237E−05, R² = 9.989E−01
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 677
#let Hp = 466
#let Wc = 12
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let ink = luma(20)
#let x0 = 82
#let x1 = 635
#let yb = 398
#let yt = 46
// 数据坐标：x 以 1e-4 为单位 0..3；y 以 1e-5 为单位 1.0..3.0
#let X(v) = x0 + v / 3.0 * (x1 - x0)
#let Y(v) = yb - (v - 1.0) / 2.0 * (yb - yt)

#let diamond(x, y, r: 4.5) = {
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yt - 8), P(x0, yb), stroke: 0.7pt + luma(110))
  draw.line(P(x0, yb), P(x1 + 4, yb), stroke: 0.7pt + luma(110))
  // x 刻度
  let xlabs = ("0.0E+00", "5.0E-05", "1.0E-04", "1.5E-04", "2.0E-04", "2.5E-04", "3.0E-04")
  for i in range(0, 7) {
    let v = i * 0.5
    draw.line(P(X(v), yb), P(X(v), yb + 5), stroke: 0.6pt + luma(110))
    draw.content(P(X(v), yb + 20), text(size: 6.8pt)[#xlabs.at(i)], anchor: "center")
  }
  // y 刻度
  let ylabs = ("1.0E-05", "1.5E-05", "2.0E-05", "2.5E-05", "3.0E-05")
  for i in range(0, 5) {
    let v = 1.0 + i * 0.5
    draw.line(P(x0 - 5, Y(v)), P(x0 + 5, Y(v)), stroke: 0.6pt + luma(110))
    draw.content(P(x0 - 8, Y(v)), text(size: 6.8pt)[#ylabs.at(i)], anchor: "east")
  }
  // 轴标题
  draw.content(P(430, 438), text(size: 8.5pt)[容积减少量 $Delta V_1$（m³）], anchor: "center")
  draw.content(P(13, 240), text(size: 8.5pt, rotate(-90deg, reflow: true)[$[c^2 A \/ 4 pi^2] T_1^2$ (m⁴)]), anchor: "center")

  // 散点（单位：x 为 1e-4，y 为 1e-5）
  let pts = ((0.0, 3.23), (0.5, 2.87), (1.0, 2.58), (1.5, 2.29), (2.0, 1.99), (2.5, 1.67), (3.0, 1.32))
  // 拟合直线（通过首末点）
  let f(v) = 3.23 - 0.637 * v
  draw.line(P(X(0.0), Y(f(0.0))), P(X(3.0), Y(f(3.0))), stroke: 0.9pt + ink)
  for (v, y) in pts {
    diamond(X(v), Y(y))
  }

  // 拟合公式
  draw.content(P(405, 28), text(size: 8pt)[$[c^2 A \/ 4 pi^2] T_1^2 = -6.442 E -02 thin Delta V_1 + 3.237 E -05$], anchor: "center")
  draw.content(P(445, 54), text(size: 8pt)[$R^2 = 9.989 E -01$], anchor: "center")
})
