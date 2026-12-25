// =====================================================================
// 图 20.8 —— 四种处理/毒物（a、b、c、d）的浓度—死亡率（Mortality rate）
// 剂量效应曲线（S 形逻辑斯蒂曲线，横轴为对数刻度 Concentration, mg/L）
// 原图：figures/fig20_8.png（1250 × 875 px）
//   · 横轴：0.1、1.0、10、100、1000 mg/L（对数等距，每十倍程 220 px）；
//   · 纵轴：Mortality rate (%)，0–100，标出 50 与 100；
//   · 四条曲线：c（青绿）最敏感（LC50≈2.6 mg/L）、a（黑，LC50≈10）、
//     b（深蓝，LC50≈40）、d（珊瑚红，曲线最平缓，LC50≈80）；
//   · 各曲线 LC50（50% 死亡率）处以 “×” 标记，顶部以同色小写字母标注曲线。
// 曲线按 logistic 模型 P = 100 / (1 + (LC50 / C)^h) 逐点绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 875
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(34), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(34), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let X(v) = 118 + (calc.log(v / 0.1, base: 10)) * 220
#let Y(v) = 744 - v * 6.93
// 逻辑斯蒂曲线
#let sigmoid(lc50, h, col, th: 8) = {
  let pts = ()
  for i in range(0, 101) {
    let lv = -1 + i * 0.04  // log10(v) 从 -1 到 3
    let v = calc.pow(10, lv)
    let p = 100 / (1 + calc.pow(lc50 / v, h))
    pts.push((X(v), Y(p)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: S(th)))
}
// 叉号标记
#let cross(x, y, col, s: 14, th: 7) = {
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: (paint: col, thickness: S(th)))
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: (paint: col, thickness: S(th)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 坐标轴 =====================
  draw.line(P(118, 744), P(118, 51), stroke: (paint: black, thickness: S(5)))
  draw.line(P(118, 744), P(1080, 744), stroke: (paint: black, thickness: S(5)))
  for (v, lab) in ((0.1, "0.1"), (1.0, "1.0"), (10.0, "10"), (100.0, "100"), (1000.0, "1000")) {
    let x = X(v)
    draw.line(P(x, 744), P(x, 726), stroke: (paint: black, thickness: S(4)))
    T(x, 794, lab, size: S(36), weight: "bold")
  }
  for v in (50, 100) {
    let y = Y(v)
    draw.line(P(118, y), P(96, y), stroke: (paint: black, thickness: S(4)))
    T(86, y, str(v), size: S(36), anchor: "east", weight: "bold")
  }
  T(28, 388, [死亡率 (%)], size: S(38), ang: -90deg, weight: "bold")
  T(557, 845, [浓度 (mg/L)], size: S(38), weight: "bold")

  // ===================== 四条剂量效应曲线 =====================
  let c_col = rgb("#5fc9b8")
  let a_col = rgb("#1a1a1a")
  let b_col = rgb("#3f5a8a")
  let d_col = rgb("#e8837a")
  sigmoid(2.6, 2.4, c_col)
  sigmoid(10.0, 2.0, a_col)
  sigmoid(40.0, 1.7, b_col)
  sigmoid(80.0, 0.9, d_col)

  // ===================== LC50 叉号 =====================
  cross(X(2.6), Y(50), c_col)
  cross(X(10.0), Y(50), a_col)
  cross(X(40.0), Y(50), b_col)
  cross(X(80.0), Y(50), d_col)

  // ===================== 顶部字母标注 =====================
  T(620, 26, [c], size: S(44), fill: c_col, weight: "bold")
  T(716, 26, [a], size: S(44), fill: a_col, weight: "bold")
  T(872, 26, [b], size: S(44), fill: b_col, weight: "bold")
  T(1000, 26, [d], size: S(44), fill: d_col, weight: "bold")
})
